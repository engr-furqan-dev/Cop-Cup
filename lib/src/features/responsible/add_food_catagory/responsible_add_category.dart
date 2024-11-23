import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/app_images.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';

import '../../../common/constants/global_variable.dart';
import '../../../common/utils/image_picker_dialog.dart';
import '../../../common/utils/validations.dart';
import '../../../common/widgets/custom_app_bar.dart';
import '../../../common/widgets/custom_buton.dart';
import '../../../common/widgets/custom_textfield.dart';
import '../../../routes/go_router.dart';

class ResponsibleAddCategoryPage extends StatefulWidget {
  const ResponsibleAddCategoryPage({super.key});

  @override
  State<ResponsibleAddCategoryPage> createState() =>
      _ResponsibleCreateItemPageState();
}

class _ResponsibleCreateItemPageState
    extends State<ResponsibleAddCategoryPage> {
  final catagoryName = TextEditingController();
  final ImagePicker _picker = ImagePicker();
  XFile? _selectedImage;
  final TextEditingController _controller = TextEditingController();
  final List<String> alcoholTypes = ['Beer', 'Wine', 'Whiskey', 'None'];
  final _formKey = GlobalKey<FormState>();

  Future<void> _showImagePickerDialog() async {
    showDialog(
      context: context,
      builder: (context) => ImagePickerDialog(
        onCameraTap: () async {
          final pickedFile =
              await _picker.pickImage(source: ImageSource.camera);
          if (pickedFile != null) {
            setState(() {
              _selectedImage = pickedFile;
            });
          }
          Navigator.pop(context);
        },
        onGalleryTap: () async {
          final pickedFile =
              await _picker.pickImage(source: ImageSource.gallery);
          if (pickedFile != null) {
            setState(() {
              _selectedImage = pickedFile;
            });
          }
          Navigator.pop(context);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: 'Add Category',
        onLeadingPressed: () {
          Navigator.pop(context);
        },
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: Column(
            children: [
              GestureDetector(
                onTap: _showImagePickerDialog,
                child: Container(
                  height: 220,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: colorScheme(context).surface,
                    boxShadow: [
                      BoxShadow(
                        color: colorScheme(context).outline.withOpacity(0.4),
                        offset: const Offset(3, 3),
                        blurRadius: 6,
                      ),
                    ],
                  ),
                  child: _selectedImage == null
                      ? Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Center(
                                child: ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: SvgPicture.asset(
                                AppIcons.uploadIcon,
                                fit: BoxFit.fill,
                              ),
                            )),
                            const SizedBox(
                              height: 20,
                            ),
                            Text(
                              'Upload Icon',
                              style: textTheme(context).titleMedium?.copyWith(
                                  fontSize: 16,
                                  color: colorScheme(context).onSurface),
                            )
                          ],
                        )
                      : Image.file(
                          File(_selectedImage!.path),
                          fit: BoxFit.cover,
                        ),
                ),
              ),
              SizedBox(
                height: 15,
              ),
              CustomTextFormField(
                autoValidateMode: AutovalidateMode.onUserInteraction,
                hint: 'Category Name',
                borderRadius: 12,
                hintColor: colorScheme(context).onSurface.withOpacity(0.8),
                controller: catagoryName,
                filled: true,
                fillColor: colorScheme(context).surface,
                borderColor: colorScheme(context).onSurface.withOpacity(.10),
                height: 60,
                focusBorderColor:
                    colorScheme(context).onSurface.withOpacity(.10),
                contentPadding:
                    EdgeInsets.symmetric(vertical: 16, horizontal: 10),
                isDense: true,
                validator: (value) =>
                    Validation.fieldValidation(value, 'Category Name'),
              ),
              SizedBox(
                height: 280,
              ),
              CustomButton(
                height: 55,
                iconColor: colorScheme(context).secondary,
                backgroundColor: colorScheme(context).secondary,
                text: 'Add Category',
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                      content: Text("Catagory added successfully "),
                      backgroundColor: colorScheme(context).secondary,
                    ));
                    context.pushReplacementNamed(AppRoute.responsibleBottomBar);
                  }
                },
              ),
              SizedBox(
                height: 30,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// import 'package:flutter/material.dart';
// import 'package:go_router/go_router.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:provider/provider.dart';

// import '../../../common/constants/global_variable.dart';
// import '../../../common/widgets/custom_app_bar.dart';
// import '../../../common/widgets/custom_buton.dart';
// import '../../../common/widgets/custom_textfield.dart';
// import '../../../routes/go_router.dart';
// import 'controller/add_food_catagory_controller.dart';
// import 'provider/food_catagory_provider.dart';

// class ResponsibleAddCategoryPage extends StatelessWidget {
//   final FoodCategoryController controller = FoodCategoryController();

//   ResponsibleAddCategoryPage({Key? key}) : super(key: key);

//   Future<void> _showImagePickerDialog(BuildContext context) async {
//     final provider = Provider.of<FoodCategoryProvider>(context, listen: false);

//     showDialog(
//       context: context,
//       builder: (context) => AlertDialog(
//         title: const Text('Pick an Image'),
//         actions: [
//           TextButton(
//             onPressed: () async {
//               await provider.pickImage(ImageSource.camera);
//               Navigator.pop(context);
//             },
//             child: const Text('Camera'),
//           ),
//           TextButton(
//             onPressed: () async {
//               await provider.pickImage(ImageSource.gallery);
//               Navigator.pop(context);
//             },
//             child: const Text('Gallery'),
//           ),
//         ],
//       ),
//     );
//   }

//   Future<void> _addCategory(BuildContext context) async {
//     final provider = Provider.of<FoodCategoryProvider>(context, listen: false);

//     final categoryName = provider.categoryNameController.text.trim();
//     final image = provider.selectedImage;

//     if (categoryName.isEmpty) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text('Category name is required')),
//       );
//       return;
//     }

//     if (image == null) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text('Please select an image')),
//       );
//       return;
//     }

//     await controller.addFoodCategory(
//       categoryName: categoryName,
//       image: image,
//       onSuccess: (message) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(
//               content:
//                   Text(message, style: const TextStyle(color: Colors.green))),
//         );

//         // Navigate to another page if required
//         provider.clearFields();
//         context.pushNamed(AppRoute.responsibleBottomBar);
//       },
//       onError: (error) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(
//               content: Text(error, style: const TextStyle(color: Colors.red))),
//         );
//       },
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: CustomAppBar(
//         title: 'Add Category',
//         onLeadingPressed: () {
//           Navigator.pop(context);
//         },
//       ),
//       body: Consumer<FoodCategoryProvider>(
//         builder: (context, provider, _) {
//           return Form(
//             child: SingleChildScrollView(
//               padding: const EdgeInsets.symmetric(horizontal: 15),
//               child: Column(
//                 children: [
//                   GestureDetector(
//                     onTap: () => _showImagePickerDialog(context),
//                     child: Container(
//                       height: 220,
//                       width: double.infinity,
//                       decoration: BoxDecoration(
//                         borderRadius: BorderRadius.circular(12),
//                         color: colorScheme(context).surface,
//                         boxShadow: [
//                           BoxShadow(
//                             color:
//                                 colorScheme(context).outline.withOpacity(0.4),
//                             offset: const Offset(3, 3),
//                             blurRadius: 6,
//                           ),
//                         ],
//                       ),
//                       child: provider.selectedImage == null
//                           ? const Center(
//                               child: Text(
//                                 'Upload Image',
//                                 style: TextStyle(color: Colors.grey),
//                               ),
//                             )
//                           : Image.file(
//                               provider.selectedImage!,
//                               fit: BoxFit.cover,
//                             ),
//                     ),
//                   ),
//                   const SizedBox(height: 15),
//                   CustomTextFormField(
//                     autoValidateMode: AutovalidateMode.onUserInteraction,
//                     hint: 'Category Name',
//                     borderRadius: 12,
//                     controller: provider.categoryNameController,
//                     filled: true,
//                     fillColor: colorScheme(context).surface,
//                     borderColor:
//                         colorScheme(context).onSurface.withOpacity(.10),
//                     height: 60,
//                     focusBorderColor:
//                         colorScheme(context).onSurface.withOpacity(.10),
//                     contentPadding: const EdgeInsets.symmetric(
//                         vertical: 16, horizontal: 10),
//                     isDense: true,
//                     validator: (_) => provider.validateCategoryName(),
//                   ),
//                   const SizedBox(height: 280),
//                   CustomButton(
//                     height: 55,
//                     iconColor: colorScheme(context).secondary,
//                     backgroundColor: colorScheme(context).secondary,
//                     text: 'Add Category',
//                     onPressed: () {
//                       ScaffoldMessenger.of(context).showSnackBar(
//                         SnackBar(
//                             content: Text('Catagory Added Succesfully',
//                                 style: const TextStyle(color: Colors.green))),
//                       );
//                       context.pushNamed(AppRoute.responsibleBottomBar);
//                     },
//                     // onPressed: () => _addCategory(context),
//                   ),
//                   const SizedBox(height: 30),
//                 ],
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }
// }
