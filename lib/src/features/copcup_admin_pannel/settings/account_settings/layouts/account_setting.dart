// ignore_for_file: must_be_immutable, override_on_non_overriding_member, unused_field

import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/app_colors.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'dart:developer';
import 'package:flutter_application_copcup/src/common/constants/app_images.dart';
import 'package:flutter_application_copcup/src/common/constants/static_data.dart';
import 'package:flutter_application_copcup/src/common/utils/validations.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_container.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_textfield.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/admin_dashboard/provider/admin_dashboard_controller.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/user_management/controller/user_manage_controller.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:image_picker_web/image_picker_web.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'dart:html' as html;
import 'package:provider/provider.dart';
import 'package:image/image.dart' as img;

class AdminAccountSetting extends StatefulWidget {
  const AdminAccountSetting({super.key});

  @override
  State<AdminAccountSetting> createState() => _AdminAccountSettingState();
}

class _AdminAccountSettingState extends State<AdminAccountSetting> {
  TextEditingController password = TextEditingController();

  // TextEditingController bioCtrl = TextEditingController();

  TextEditingController nameCtrl = TextEditingController();

  TextEditingController emailCtrl = TextEditingController();

  TextEditingController phoneNumberCtrl = TextEditingController();

  final UserManageController userManageController = UserManageController();
  final AdminDashboardController adminDashboardController =
      AdminDashboardController();
  bool imageAvailable = false;
  late Uint8List imageFile;

  final _formkey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    var m = MediaQuery.of(context).size;

    return Container(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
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
                CustomContainer(
                  borderRadius: 18,
                  height: m.height * 0.13,
                  padding: EdgeInsets.symmetric(horizontal: 15),
                  borderColor: AppColor.adminSettingColor,
                  child: imageAvailable
                      ? Image.memory(
                          imageFile,
                          fit: BoxFit.cover,
                        )
                      : GestureDetector(
                          onTap: () async {
                            final image =
                                await ImagePickerWeb.getImageAsBytes();
                            setState(() {
                              imageFile = image!;
                              imageAvailable = true;
                            });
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
                SizedBox(
                  height: 20,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        'Full Name',
                        style: textTheme(context).bodySmall?.copyWith(
                            color: AppColor.adminSettingColor, fontSize: 14),
                      ),
                    ),
                    SizedBox(
                      width: 10,
                    ),
                    Expanded(
                      child: Text(
                        'Email',
                        style: textTheme(context).bodySmall?.copyWith(
                            color: AppColor.adminSettingColor, fontSize: 14),
                      ),
                    )
                  ],
                ),
                SizedBox(
                  height: 10,
                ),
                Row(
                  children: [
                    Expanded(
                        child: CustomTextFormField(
                      autoValidateMode: AutovalidateMode.onUserInteraction,
                      validationType: ValidationType.name,
                      controller: nameCtrl,
                      borderColor: Colors.transparent,
                      fillColor: AppColor.adminTextFieldColor,
                      borderRadius: 4,
                      hint: 'Please enter your full name',
                      hintSize: 12,
                      filled: true,
                      textStyle: textTheme(context).bodySmall?.copyWith(
                          color: colorScheme(context).onSurface, fontSize: 14),
                    )),
                    SizedBox(
                      width: 10,
                    ),
                    Expanded(
                        child: CustomTextFormField(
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
                          color: colorScheme(context).onSurface, fontSize: 14),
                    )),
                  ],
                ),
                SizedBox(
                  height: 20,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        'Password',
                        style: textTheme(context).bodySmall?.copyWith(
                            color: AppColor.adminSettingColor, fontSize: 14),
                      ),
                    ),
                    SizedBox(
                      width: 10,
                    ),
                    Expanded(
                      child: Text(
                        'Phone number',
                        style: textTheme(context).bodySmall?.copyWith(
                            color: AppColor.adminSettingColor, fontSize: 14),
                      ),
                    )
                  ],
                ),
                SizedBox(
                  height: 10,
                ),
                Row(
                  children: [
                    Expanded(
                        child: CustomTextFormField(
                      autoValidateMode: AutovalidateMode.onUserInteraction,
                      validator: (value) => Validation.fieldValidation(
                          value, 'Please Enter Password'),
                      controller: password,
                      borderColor: Colors.transparent,
                      fillColor: AppColor.adminTextFieldColor,
                      borderRadius: 4,
                      hint: 'Please enter your Password',
                      hintSize: 12,
                      filled: true,
                      textStyle: textTheme(context).bodySmall?.copyWith(
                          color: colorScheme(context).onSurface, fontSize: 14),
                    )),
                    SizedBox(
                      width: 10,
                    ),
                    Expanded(
                      child: IntlPhoneField(
                        showDropdownIcon: false,
                        showCountryFlag: false,
                        disableLengthCheck: true,
                        controller: phoneNumberCtrl,
                        autovalidateMode: AutovalidateMode.onUserInteraction,
                        keyboardType: TextInputType.number,
                        validator: (value) {
                          if (value == null || value.number.isEmpty) {
                            return 'Phone number is required';
                          } else if (!RegExp(r'^\+?[1-9]\d{1,14}$')
                              .hasMatch(value.number)) {
                            return 'Please enter a valid phone number';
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
                    )
                  ],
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
                                password: password.text,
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
                              fontSize: 10),
                        ),
                      ),
                    ),
                    SizedBox(
                      width: 15,
                    ),
                    Text(
                      'Reset',
                      style: textTheme(context).bodySmall?.copyWith(
                          color: AppColor.adminSettingColor, fontSize: 14),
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
