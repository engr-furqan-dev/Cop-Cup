import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_textfield.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';

import '../../../common/constants/app_images.dart';
import '../../../common/constants/global_variable.dart';
import '../../../common/utils/image_picker_dialog.dart';
import '../../../common/widgets/custom_app_bar.dart';
import '../../../common/widgets/custom_buton.dart';
import '../../../routes/go_router.dart';

class ResponsibleCreateItemPage extends StatefulWidget {
  const ResponsibleCreateItemPage({super.key});

  @override
  State<ResponsibleCreateItemPage> createState() =>
      _ResponsibleCreateItemPageState();
}

class _ResponsibleCreateItemPageState extends State<ResponsibleCreateItemPage> {
  final ImagePicker _picker = ImagePicker();
  XFile? _selectedImage;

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
      body: Padding(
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
              hint: 'Item Name',
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 15),
              child: CustomTextFormField(
                hint: 'Item Price',
              ),
            ),
            CustomTextFormField(
              hint: 'Category',
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 15),
              child: CustomTextFormField(
                maxline: 5,
                hint: 'Item Description',
              ),
            ),
            CustomTextFormField(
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
                context.pushNamed(AppRoute.responsibleCreateItemPage);
              },
            ),
          ],
        ),
      ),
    );
  }
}
