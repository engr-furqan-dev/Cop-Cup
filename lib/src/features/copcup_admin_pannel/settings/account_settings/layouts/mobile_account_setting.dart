import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/app_colors.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'dart:developer';

import 'package:flutter_application_copcup/src/common/constants/app_images.dart';
import 'package:flutter_application_copcup/src/common/constants/static_data.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_container.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_textfield.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/user_management/controller/user_manage_controller.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:provider/provider.dart';

// ignore: must_be_immutable
class MobileAccountSetting extends StatefulWidget {
  const MobileAccountSetting({super.key});

  @override
  State<MobileAccountSetting> createState() => _MobileAccountSettingState();
}

class _MobileAccountSettingState extends State<MobileAccountSetting> {
  TextEditingController nameCtrl = TextEditingController();

  TextEditingController emailCtrl = TextEditingController();

  TextEditingController phoneNumberCtrl = TextEditingController();
  TextEditingController passwordCtrl = TextEditingController();
  final UserManageController userManageController = UserManageController();
  final _formkey = GlobalKey<FormState>();
  bool imageAvailable = false;
  late Uint8List imageFile;

  @override
  Widget build(BuildContext context) {
    var m = MediaQuery.of(context).size;

    return Container(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10.0),
        child: SingleChildScrollView(
          child: Form(
            key: _formkey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Your Profile  Picture',
                ),
                SizedBox(
                  height: 10,
                ),
                DottedBorder(
                  borderType: BorderType.RRect,
                  radius: Radius.circular(18),
                  dashPattern: [8, 4],
                  strokeWidth: 1,
                  child: CustomContainer(
                    borderRadius: 18,
                    height: m.height * 0.15,
                    width: 120,
                    child: imageAvailable
                        ? Image.memory(
                            imageFile,
                            fit: BoxFit.cover,
                          )
                        : GestureDetector(
                            onTap: () async {
                              // final image =
                              //     await ImagePickerWeb.getImageAsBytes();
                              // setState(() {
                              //   imageFile = image!;
                              //   imageAvailable = true;
                              // });
                            },
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                SvgPicture.asset(
                                  AppIcons.adminGalleryIcon,
                                  height: 20,
                                ),
                                Text(
                                  'Upload your\nphoto',
                                  textAlign: TextAlign.center,
                                  style: textTheme(context).bodySmall?.copyWith(
                                      color: AppColor.adminSettingColor,
                                      fontSize: 10),
                                )
                              ],
                            ),
                          ),
                  ),
                ),
                SizedBox(
                  height: 20,
                ),
                Text(
                  'Name',
                  style: textTheme(context).bodySmall?.copyWith(
                      color: AppColor.adminSettingColor,
                      fontSize: m.width * 0.03),
                ),
                SizedBox(
                  height: 10,
                ),
                CustomTextFormField(
                  autoValidateMode: AutovalidateMode.onUserInteraction,
                  validationType: ValidationType.name,
                  controller: nameCtrl,
                  borderColor: Colors.transparent,
                  fillColor: AppColor.adminTextFieldColor,
                  borderRadius: 4,
                  hint: 'Please enter your name',
                  hintSize: 12,
                  filled: true,
                  textStyle: textTheme(context).bodySmall?.copyWith(
                        color: colorScheme(context).onSurface,
                      ),
                ),
                SizedBox(
                  height: 10,
                ),
                Text(
                  'Email',
                  style: textTheme(context).bodySmall?.copyWith(
                      color: AppColor.adminSettingColor,
                      fontSize: m.width * 0.03),
                ),
                SizedBox(
                  height: 10,
                ),
                CustomTextFormField(
                  autoValidateMode: AutovalidateMode.onUserInteraction,
                  validationType: ValidationType.email,
                  controller: emailCtrl,
                  borderColor: Colors.transparent,
                  fillColor: AppColor.adminTextFieldColor,
                  borderRadius: 4,
                  hint: 'Please enter your email',
                  hintSize: 12,
                  filled: true,
                  textStyle: textTheme(context).bodySmall?.copyWith(
                        color: colorScheme(context).onSurface,
                      ),
                ),
                SizedBox(
                  height: 10,
                ),
                Text(
                  'Password',
                  style: textTheme(context).bodySmall?.copyWith(
                      color: AppColor.adminSettingColor,
                      fontSize: m.width * 0.03),
                ),
                SizedBox(
                  height: 10,
                ),
                CustomTextFormField(
                  autoValidateMode: AutovalidateMode.onUserInteraction,
                  validationType: ValidationType.password,
                  controller: passwordCtrl,
                  borderColor: Colors.transparent,
                  fillColor: AppColor.adminTextFieldColor,
                  borderRadius: 4,
                  hint: 'Please enter your Password',
                  hintSize: 12,
                  filled: true,
                  textStyle: textTheme(context).bodySmall?.copyWith(
                        color: colorScheme(context).onSurface,
                      ),
                ),
                SizedBox(
                  height: 10,
                ),
                Text(
                  'Phone number',
                  style: textTheme(context).bodySmall?.copyWith(
                        color: AppColor.adminSettingColor,
                      ),
                ),
                SizedBox(
                  height: 10,
                ),
                IntlPhoneField(
                  showDropdownIcon: false,
                  showCountryFlag: false,
                  disableLengthCheck: true,
                  controller: phoneNumberCtrl,
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  keyboardType: TextInputType.number,
                  validator: (value) {
                    if (value == null || value.number.isEmpty) {
                      return 'Phone number is required';
                    }
                    return null; // No error
                  },
                  decoration: InputDecoration(
                    hintText: 'Please enter your phone number',
                    hintStyle: textTheme(context).bodySmall?.copyWith(
                        color: AppColor.adminSettingColor, fontSize: 14),
                    fillColor: AppColor.adminTextFieldColor,
                    filled: true,
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide(
                          color: Colors.transparent,
                        )),
                    enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide(
                          color: Colors.transparent,
                        )),
                    focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide(
                          color: Colors.transparent,
                        )),
                    disabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide(
                          color: Colors.transparent,
                        )),
                    errorBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide(
                          color: Colors.red,
                        )),
                  ),
                ),
                SizedBox(
                  height: 20,
                ),
                Row(
                  children: [
                    Consumer<UserManageController>(
                      builder: (context, userController, child) =>
                          CustomContainer(
                        onTap: () {
                          print("Its working");
                          if (_formkey.currentState?.validate() ?? false) {
                            print("its valid");

                            if (imageFile != null) {
                              print("byteData is $imageFile");

                              userManageController.updateUser(
                                contact_number: phoneNumberCtrl.text,
                                email: emailCtrl.text,
                                name: nameCtrl.text,
                                password: passwordCtrl.text,
                                context: context,
                                id: StaticData.userId,
                                profileimage: imageFile,
                              );
                            } else {
                              log('image-----------{$imageFile}');
                            }
                          }
                        },
                        color: colorScheme(context).secondary,
                        borderRadius: 100,
                        padding:
                            EdgeInsets.symmetric(horizontal: 15, vertical: 7),
                        child: Text(
                          'Update Profile',
                          style: textTheme(context).bodySmall?.copyWith(
                              color: colorScheme(context).surface,
                              fontWeight: FontWeight.w600,
                              fontSize: m.width * 0.035),
                        ),
                      ),
                    ),
                    SizedBox(
                      width: 15,
                    ),
                    Text(
                      'Reset',
                      style: textTheme(context).bodySmall?.copyWith(
                          color: AppColor.adminSettingColor,
                          fontSize: m.width * 0.035),
                    )
                  ],
                ),
                SizedBox(
                  height: 20,
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
