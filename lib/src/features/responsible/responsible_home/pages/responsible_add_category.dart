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
      body: Padding(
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
                  validator: (value) => Validation.priceValidation(
                    value,
                  ),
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
                validator: (value) => Validation.timingValidation(
                  value,
                ),
                hint: 'Timings',
              ),
              SizedBox(
                height: 20,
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
              Spacer(),
              CustomButton(
                height: 55,
                iconColor: colorScheme(context).secondary,
                backgroundColor: colorScheme(context).secondary,
                text: 'Add Category',
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    context.pushNamed(AppRoute.responsibleSupportRequestPage);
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
