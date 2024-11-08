import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/utils/validations.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_textfield.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../common/constants/app_images.dart';
import '../../../../common/constants/global_variable.dart';
import '../../../../common/utils/image_picker_dialog.dart';
import '../../../../common/widgets/custom_app_bar.dart';
import '../../../../common/widgets/custom_buton.dart';
import '../../../../routes/go_router.dart';

class ResponsibleCreateItemPage extends StatefulWidget {
  const ResponsibleCreateItemPage({super.key});

  @override
  State<ResponsibleCreateItemPage> createState() =>
      _ResponsibleCreateItemPageState();
}

class _ResponsibleCreateItemPageState extends State<ResponsibleCreateItemPage> {
  final ImagePicker _picker = ImagePicker();
  XFile? _selectedImage;
  final TextEditingController _controller = TextEditingController();
  final List<String> alcoholTypes = [
    'Beer',
    'Wine',
    'Whiskey',
    'Non-Alcoholic'
  ];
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
        title: 'Manage Category',
        onLeadingPressed: () {
          Navigator.pop(context);
        },
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 15),
        child: Form(
          key: _formKey,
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
                validator: (value) =>
                    Validation.fieldValidation(value, 'Item Name'),
                hint: 'Item Name',
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 15),
                child: CustomTextFormField(
                  validator: (value) =>
                      Validation.fieldValidation(value, 'Item Price'),
                  hint: 'Item Price',
                ),
              ),
              CustomTextFormField(
                validator: (value) =>
                    Validation.fieldValidation(value, 'Category'),
                hint: 'Category',
              ),
              SizedBox(
                height: 15,
              ),
              CustomTextFormField(
                validator: (value) => Validation.fieldValidation(
                    value, 'Type of Alcohol or not?'),
                hint: 'Type of Alcohol or not?',
                controller: _controller,
                suffixIcon: PopupMenuButton<String>(
                  icon: Icon(
                    Icons.arrow_drop_down,
                    color: Theme.of(context)
                        .colorScheme
                        .onSurface
                        .withOpacity(0.4),
                  ),
                  onSelected: (String value) {
                    setState(() {
                      _controller.text = value;
                    });
                  },
                  itemBuilder: (BuildContext context) {
                    return alcoholTypes
                        .map<PopupMenuItem<String>>((String value) {
                      return PopupMenuItem<String>(
                        value: value,
                        child: Text(value),
                      );
                    }).toList();
                  },
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(vertical: 15),
                child: CustomTextFormField(
                  validator: (value) =>
                      Validation.fieldValidation(value, 'Item Description'),
                  maxline: 5,
                  hint: 'Item Description',
                ),
              ),
              CustomTextFormField(
                validator: (value) =>
                    Validation.fieldValidation(value, 'Timings'),
                hint: 'Timings',
              ),
              SizedBox(
                height: 20,
              ),
              CustomButton(
                height: 55,
                iconColor: colorScheme(context).secondary,
                backgroundColor: colorScheme(context).secondary,
                text: 'Add Item',
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    context.pushNamed(AppRoute.responsibleAddCategoryPage);
                  }
                },
              ),
              SizedBox(
                height: 15,
              )
            ],
          ),
        ),
      ),
    );
  }
}
