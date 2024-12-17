// ignore_for_file: unused_local_variable, unused_field
import 'dart:developer';
import 'dart:io';
import 'package:country_picker/country_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_application_copcup/src/common/constants/app_images.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_application_copcup/src/common/utils/validations.dart';

import 'package:flutter_application_copcup/src/common/widgets/custom_buton.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_textfield.dart';
import 'package:flutter_application_copcup/src/features/user/auth/controller/auth_controller.dart';
import 'package:flutter_application_copcup/src/features/user/auth/provider/country_picker_provider.dart';
import 'package:flutter_application_copcup/src/features/user/auth/provider/password_visibility_provider.dart';
import 'package:flutter_application_copcup/src/features/user/profile/provider/user_data_provider.dart';

import 'package:flutter_application_copcup/src/routes/go_router.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import '../../../../common/widgets/custom_app_bar.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class EditProfilePage extends StatefulWidget {
  const EditProfilePage({
    super.key,
  });

  @override
  _EditProfilePageState createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  final name = TextEditingController();
  final email = TextEditingController();
  final ImagePicker _picker = ImagePicker();
  File? _selectedImage;
  final TextEditingController _controller = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  Future<void> _showImagePickerDialog() async {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Select Image"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.camera_alt),
              title: const Text("Take Photo"),
              onTap: () async {
                final pickedFile = await _picker.pickImage(
                  source: ImageSource.camera,
                );
                if (pickedFile != null) {
                  await _cropImage(File(pickedFile.path));
                }
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.photo),
              title: const Text("Choose from Gallery"),
              onTap: () async {
                final pickedFile = await _picker.pickImage(
                  source: ImageSource.gallery,
                );
                if (pickedFile != null) {
                  await _cropImage(File(pickedFile.path));
                }
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _cropImage(File imageFile) async {
    final croppedFile = await ImageCropper().cropImage(
      sourcePath: imageFile.path,
      compressFormat: ImageCompressFormat.jpg,
      compressQuality: 100,
      uiSettings: [
        AndroidUiSettings(
          toolbarTitle: 'Crop Image',
          toolbarColor: Theme.of(context).primaryColor,
          toolbarWidgetColor: Colors.white,
          initAspectRatio: CropAspectRatioPreset.square,
          lockAspectRatio: true,
        ),
        IOSUiSettings(
          title: 'Crop Image',
        ),
      ],
    );
    if (croppedFile != null) {
      setState(() {
        _selectedImage = File(croppedFile.path);
      });
    }
  }

  @override
  void initState() {
    super.initState();
    final user = Provider.of<UserDataProvider>(context, listen: false).user;
    if (user != null) {
      name.text = user.name ?? '';
      email.text = user.email ?? '';
      _controller.text = user.contactNumber ?? '';
    }
  }

  @override
  Widget build(BuildContext context) {
    final countryPickerProvider = Provider.of<CountryPickerProvider>(
      context,
    );
    final _provider =
        Provider.of<PasswordVisibilityProvider>(context, listen: false);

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
            child: Column(
              children: [
                Center(
                  child: Stack(
                    children: [
                      Container(
                        height: 110,
                        width: 130,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border:
                              Border.all(color: Theme.of(context).primaryColor),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            CircleAvatar(
                              radius: 50,
                              backgroundImage: _selectedImage == null
                                  ? NetworkImage(
                                      'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSwRPWpO-12m19irKlg8znjldmcZs5PO97B6A&s',
                                    )
                                  : FileImage(_selectedImage!) as ImageProvider,
                            ),
                          ],
                        ),
                      ),
                      Positioned(
                        bottom: 0,
                        right: 0,
                        child: GestureDetector(
                          onTap: () {
                            _showImagePickerDialog();
                          },
                          child: Container(
                            padding: EdgeInsets.all(6),
                            decoration: BoxDecoration(
                              border: Border.all(
                                  color: Theme.of(context).primaryColor,
                                  width: 4),
                              borderRadius: BorderRadius.circular(12),
                              color: colorScheme(context).surface,
                            ),
                            child: Icon(
                              Icons.photo_outlined,
                              color: Theme.of(context).primaryColor,
                              size: 20,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 50),
                CustomTextFormField(
                  prefixIcon: Padding(
                    padding: const EdgeInsets.all(15.0),
                    child: SvgPicture.asset(
                      AppIcons.profileInActiveIcon,
                      color: colorScheme(context).onSurface,
                    ),
                  ),
                  hint: AppLocalizations.of(context)!.nameHint,
                  autoValidateMode: AutovalidateMode.onUserInteraction,
                  validationType: ValidationType.name,
                  controller: name,
                  filled: true,
                  fillColor: colorScheme(context).surface,
                  height: 60,
                  isDense: true,
                  borderColor: colorScheme(context).onSurface.withOpacity(.10),
                  focusBorderColor:
                      colorScheme(context).onSurface.withOpacity(.10),
                  contentPadding:
                      const EdgeInsets.symmetric(vertical: 23, horizontal: 10),
                ),
                SizedBox(height: 20),
                CustomTextFormField(
                  prefixIcon: Padding(
                    padding: const EdgeInsets.all(15.0),
                    child: SvgPicture.asset(
                      AppIcons.emailIcon,
                    ),
                  ),
                  hint: AppLocalizations.of(context)!.emailHint,
                  autoValidateMode: AutovalidateMode.onUserInteraction,
                  controller: email,
                  filled: true,
                  validationType: ValidationType.email,
                  height: 70,
                  isDense: true,
                  borderRadius: 12,
                  hintColor: colorScheme(context).onSurface.withOpacity(0.8),
                  fillColor: colorScheme(context).surface,
                  borderColor: colorScheme(context).onSurface.withOpacity(.10),
                  focusBorderColor:
                      colorScheme(context).onSurface.withOpacity(.10),
                  contentPadding:
                      const EdgeInsets.symmetric(vertical: 23, horizontal: 10),
                  isEnabled: false,
                  customDecoration: InputDecoration(
                      disabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                              color: colorScheme(context)
                                  .onSurface
                                  .withOpacity(.10)))),
                ),
                SizedBox(height: 20),
                Consumer<PasswordVisibilityProvider>(
                    builder: (context, visibilityProvider, child) {
                  return CustomTextFormField(
                    prefixIcon: Padding(
                      padding: const EdgeInsets.all(15.0),
                      child: SvgPicture.asset(
                        AppIcons.lockIcon,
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
                    validationType: ValidationType.password,
                    obscureText: visibilityProvider.isPasswordObscured,
                    hint: AppLocalizations.of(context)!.passwordHint,
                    controller: visibilityProvider.password,
                    filled: true,
                    fillColor: colorScheme(context).surface,
                    height: 60,
                    isDense: true,
                    borderColor:
                        colorScheme(context).onSurface.withOpacity(.10),
                    focusBorderColor:
                        colorScheme(context).onSurface.withOpacity(.10),
                    contentPadding: const EdgeInsets.symmetric(
                        vertical: 23, horizontal: 10),
                    autoValidateMode: AutovalidateMode.onUserInteraction,
                  );
                }),
                SizedBox(
                  height: 10,
                ),
                CustomTextFormField(
                  controller: _controller,
                  autoValidateMode: AutovalidateMode.onUserInteraction,
                  validator: (value) =>
                      Validation.fieldValidation(value, 'Country'),
                  textStyle: textTheme(context).bodyLarge?.copyWith(
                      color: colorScheme(context).onSurface.withOpacity(0.7),
                      fontWeight: FontWeight.w700),
                  borderRadius: 12,
                  hintColor: colorScheme(context).onSurface.withOpacity(0.8),
                  filled: true,
                  fillColor: colorScheme(context).surface,
                  borderColor: colorScheme(context).onSurface.withOpacity(.10),
                  height: 70,
                  keyboardType: TextInputType.number,
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                    LengthLimitingTextInputFormatter(12),
                  ],
                  focusBorderColor:
                      colorScheme(context).onSurface.withOpacity(.10),
                  contentPadding: const EdgeInsets.symmetric(
                    vertical: 20.0,
                    horizontal: 10.0,
                  ),
                  prefixIcon: GestureDetector(
                    onTap: () {
                      showCountryPicker(
                        context: context,
                        showPhoneCode: true,
                        onSelect: (Country country) {
                          countryPickerProvider.updateCountry(
                            country.flagEmoji,
                            '+${country.phoneCode}',
                          );
                          _controller.text = '+${country.phoneCode} ';
                          _controller.selection = TextSelection.fromPosition(
                            TextPosition(offset: _controller.text.length),
                          );
                        },
                      );
                    },
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const SizedBox(width: 10),
                        Text(countryPickerProvider.selectedFlag),
                        const SizedBox(width: 3),
                        Icon(
                          Icons.keyboard_arrow_down,
                          color: colorScheme(context).onSurface,
                        ),
                        const SizedBox(width: 5),
                        Text(
                          countryPickerProvider.selectedPrefix,
                          style: textTheme(context)
                              .bodyLarge
                              ?.copyWith(color: colorScheme(context).surface),
                        ),
                      ],
                    ),
                  ),
                  hint: "(+1) 724-848-1225",
                ),
                SizedBox(height: 80),
                Consumer<UserDataProvider>(
                    builder: (context, userdataProvider, child) {
                  return CustomButton(
                    text: 'Save Changes',
                    backgroundColor: colorScheme(context).primary,
                    iconColor: colorScheme(context).primary,
                    onPressed: () async {
                      if (_formKey.currentState?.validate() ?? false) {
                        await userdataProvider.updateProfileControllerData(
                          context: context,
                          profileimage: _selectedImage!,
                          name: name.text,
                          email: email.text,
                          password: _provider.password.text,
                          contact_number: _controller.text,
                          id: userdataProvider.user!.id,
                        );

                        context.pushNamed(AppRoute.userBottomNavBar);
                      }
                    },
                  );
                }),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
