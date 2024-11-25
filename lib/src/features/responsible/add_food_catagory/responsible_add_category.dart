// ignore_for_file: unused_field

import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/app_images.dart';
import 'package:flutter_application_copcup/src/features/responsible/add_food_catagory/controller/add_food_catagory_controller.dart';
import 'package:flutter_application_copcup/src/features/responsible/add_food_catagory/provider/food_catagory_provider.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import '../../../common/constants/global_variable.dart';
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
  final FoodCategoryController controller = FoodCategoryController();
  Future<void> _showImagePickerDialog(BuildContext context) async {
    final provider = Provider.of<FoodCategoryProvider>(context, listen: false);

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Pick an Image'),
        actions: [
          TextButton(
            onPressed: () async {
              await provider.pickImage(ImageSource.camera);
              Navigator.pop(context);
            },
            child: const Text('Camera'),
          ),
          TextButton(
            onPressed: () async {
              await provider.pickImage(ImageSource.gallery);
              Navigator.pop(context);
            },
            child: const Text('Gallery'),
          ),
        ],
      ),
    );
  }

  final ImagePicker _picker = ImagePicker();
  XFile? _selectedImage;
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: 'Add Category',
        onLeadingPressed: () {
          Navigator.pop(context);
        },
      ),
      body: Consumer<FoodCategoryProvider>(builder: (context, provider, _) {
        return Form(
          key: _formKey,
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: Column(
              children: [
                GestureDetector(
                  onTap: () => _showImagePickerDialog(context),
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
                    child: provider.selectedImage == null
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
                            provider.selectedImage!,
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
                  controller: provider.categoryNameController,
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
                  onPressed: () async {
                    if (_formKey.currentState!.validate()) {
                      await controller.addFoodCategory(
                        categoryName: provider.categoryNameController.text,
                        image: provider.selectedImage!,
                        onSuccess: (message) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                                content: Text(message,
                                    style:
                                        const TextStyle(color: Colors.green))),
                          );

                          context.pushReplacementNamed(
                              AppRoute.responsibleBottomBar);
                        },
                        onError: (error) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                                content: Text(error,
                                    style: const TextStyle(color: Colors.red))),
                          );
                        },
                      );
                    }
                  },
                ),
                SizedBox(
                  height: 30,
                ),
              ],
            ),
          ),
        );
      }),
    );
  }
}
