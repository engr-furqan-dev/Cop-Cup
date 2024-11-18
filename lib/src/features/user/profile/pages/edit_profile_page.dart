// ignore_for_file: unused_local_variable

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/app_images.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_application_copcup/src/common/utils/image_cropper.dart';
import 'package:flutter_application_copcup/src/common/utils/image_picker.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_buton.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_textfield.dart';
import 'package:flutter_application_copcup/src/features/user/auth/provider/password_visibility_provider.dart';
import 'package:flutter_application_copcup/src/features/user/profile/widgets/image_picker_dialogue.dart';
import 'package:flutter_application_copcup/src/routes/go_router.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import '../../../../common/widgets/custom_app_bar.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class EditProfilePage extends StatelessWidget {
  const EditProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final name = TextEditingController();
    final email = TextEditingController();

    final visibilityProvider =
        Provider.of<PasswordVisibilityProvider>(context, listen: false);

    final ImagePickerService _imagePickerService = ImagePickerService();
    final ImageCropperService _imageCropperService = ImageCropperService();
    File? _imageFile;
    final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
    final ValueNotifier<File?> _profileImageNotifier =
        ValueNotifier<File?>(null);

    Future<void> pickImage(ImageSource source, BuildContext context) async {
      File? pickedFile = await _imagePickerService.pickImage(source);

      if (pickedFile != null) {
        File? croppedFile = await _imageCropperService.cropImage(
          context: context,
          imageFile: pickedFile,
        );

        if (croppedFile != null) {
          _imageFile = croppedFile;
        }
      }
    }

    return Scaffold(
      appBar: CustomAppBar(
        title: AppLocalizations.of(context)!.editProfileTitle,
        onLeadingPressed: () {
          context.pop();
        },
      ),
      body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: SingleChildScrollView(
              child: Form(
            key: _formKey,
            child: Column(children: [
              Center(
                child: Stack(
                  children: [
                    Container(
                      height: 110,
                      width: 130,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: colorScheme(context).primary),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          ValueListenableBuilder<File?>(
                            valueListenable: _profileImageNotifier,
                            builder: (context, profileImage, child) {
                              return CircleAvatar(
                                radius: 50,
                                backgroundImage: profileImage != null
                                    ? FileImage(profileImage) as ImageProvider
                                    : NetworkImage(
                                        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSwRPWpO-12m19irKlg8znjldmcZs5PO97B6A&s'), // Default image URL
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                    Positioned(
                      bottom: 0,
                      right: 0,
                      child: GestureDetector(
                        onTap: () {
                          showModalBottomSheet(
                            context: context,
                            builder: (BuildContext context) {
                              return ImageSourceActionSheet(
                                onImageSourceSelected: (ImageSource source) {
                                  pickImage(source, context);
                                },
                              );
                            },
                          );
                        },
                        child: Container(
                          padding: EdgeInsets.all(6),
                          decoration: BoxDecoration(
                            border: Border.all(
                                color: colorScheme(context).primary, width: 4),
                            borderRadius: BorderRadius.circular(12),
                            color: colorScheme(context).surface,
                          ),
                          child: Icon(Icons.photo_outlined,
                              color: colorScheme(context).primary, size: 20),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(
                height: 50,
              ),
              CustomTextFormField(
                hint: AppLocalizations.of(context)!.nameHint,
                autoValidateMode: AutovalidateMode.onUserInteraction,
                validationType: ValidationType.name,
                borderRadius: 12,
                hintColor: colorScheme(context).onSurface.withOpacity(0.8),
                controller: name,
                filled: true,
                fillColor: colorScheme(context).surface,
                borderColor: colorScheme(context).onSurface.withOpacity(.10),
                height: 60,
                focusBorderColor:
                    colorScheme(context).onSurface.withOpacity(.10),
                contentPadding:
                    const EdgeInsets.symmetric(vertical: 23, horizontal: 20),
                isDense: true,
              ),
              SizedBox(
                height: 20,
              ),
              CustomTextFormField(
                hint: AppLocalizations.of(context)!.emailHint,
                autoValidateMode: AutovalidateMode.onUserInteraction,
                validationType: ValidationType.email,
                borderRadius: 12,
                hintColor: colorScheme(context).onSurface.withOpacity(0.8),
                controller: email,
                filled: true,
                fillColor: colorScheme(context).surface,
                borderColor: colorScheme(context).onSurface.withOpacity(.10),
                height: 70,
                focusBorderColor:
                    colorScheme(context).onSurface.withOpacity(.10),
                contentPadding:
                    EdgeInsets.symmetric(vertical: 20, horizontal: 10),
                prefixIcon: Padding(
                  padding: const EdgeInsets.all(15.0),
                  child: SvgPicture.asset(
                    AppIcons.emailIcon,
                    height: 15,
                  ),
                ),
                isDense: true,
              ),
              const SizedBox(
                height: 20,
              ),
              Consumer<PasswordVisibilityProvider>(
                builder: (context, visibilityProvider, child) {
                  return CustomTextFormField(
                    obscureText: visibilityProvider.isPasswordObscured,
                    hint: AppLocalizations.of(context)!.passwordHint,
                    autoValidateMode: AutovalidateMode.onUserInteraction,
                    validationType: ValidationType.password,
                    borderRadius: 12,
                    hintColor: colorScheme(context).onSurface.withOpacity(0.8),
                    controller: visibilityProvider.password,
                    filled: true,
                    fillColor: colorScheme(context).surface,
                    borderColor:
                        colorScheme(context).onSurface.withOpacity(.10),
                    height: 60,
                    focusBorderColor:
                        colorScheme(context).onSurface.withOpacity(.10),
                    contentPadding: const EdgeInsets.symmetric(
                        vertical: 20, horizontal: 10),
                    prefixIcon: Padding(
                      padding: const EdgeInsets.all(15.0),
                      child: SvgPicture.asset(
                        AppIcons.lockIcon,
                        height: 19,
                      ),
                    ),
                    suffixIcon: Padding(
                      padding: const EdgeInsets.all(15.0),
                      child: GestureDetector(
                        onTap: () {
                          visibilityProvider.togglePasswordVisibility();
                        },
                        child: visibilityProvider.isPasswordObscured
                            ? Icon(
                                Icons.visibility_off_outlined,
                                color: colorScheme(context)
                                    .onSurface
                                    .withOpacity(0.8),
                              )
                            : Icon(
                                Icons.visibility_outlined,
                                color: colorScheme(context)
                                    .onSurface
                                    .withOpacity(0.8),
                              ),
                      ),
                    ),
                    isDense: true,
                  );
                },
              ),
              SizedBox(
                height: 80,
              ),
              CustomButton(
                iconColor: colorScheme(context).primary,
                arrowCircleColor: colorScheme(context).surface,
                text: AppLocalizations.of(context)!.editProfileButton,
                backgroundColor: colorScheme(context).primary,
                onPressed: () {
                  if (_formKey.currentState?.validate() ?? false) {
                    context.pushNamed(AppRoute.userBottomNavBar);
                  }
                },
              ),
            ]),
          ))),
    );
  }
}
