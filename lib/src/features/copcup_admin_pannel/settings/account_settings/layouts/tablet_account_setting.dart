import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/app_colors.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'dart:developer';

import 'package:flutter_application_copcup/src/common/constants/app_images.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_container.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_textfield.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/admin_dashboard/provider/admin_dashboard_controller.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:provider/provider.dart';

// ignore: must_be_immutable
class TabletAccountSetting extends StatelessWidget {
  TabletAccountSetting({super.key});

  TextEditingController fullNameCtrl = TextEditingController();

  TextEditingController userNameCtrl = TextEditingController();

  TextEditingController bioCtrl = TextEditingController();

  TextEditingController nameCtrl = TextEditingController();

  TextEditingController emailCtrl = TextEditingController();

  TextEditingController phoneNumberCtrl = TextEditingController();
  final _formkey = GlobalKey<FormState>();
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
                Consumer<AdminDashboardController>(
                  builder: (context, value, child) => CustomContainer(
                    borderRadius: 18,
                    height: m.height * 0.13,
                    borderWidth: 1,
                    padding: EdgeInsets.symmetric(horizontal: 15),
                    borderColor: AppColor.adminSettingColor,
                    child: value.image != null
                        ? Image.file(
                            value.image!,
                            fit: BoxFit.cover,
                          )
                        : GestureDetector(
                            onTap: () {
                              value.pickImage();
                              log('Image pick successfully');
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
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        'Full Name',
                        style: textTheme(context).bodySmall?.copyWith(
                            color: AppColor.adminSettingColor,
                            fontSize: m.width * 0.014),
                      ),
                    ),
                    SizedBox(
                      width: 10,
                    ),
                    Expanded(
                      child: Text(
                        'Email',
                        style: textTheme(context).bodySmall?.copyWith(
                            color: AppColor.adminSettingColor,
                            fontSize: m.width * 0.014),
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
                      controller: fullNameCtrl,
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
                        'Username',
                        style: textTheme(context).bodySmall?.copyWith(
                            color: AppColor.adminSettingColor,
                            fontSize: m.width * 0.014),
                      ),
                    ),
                    SizedBox(
                      width: 10,
                    ),
                    Expanded(
                      child: Text(
                        'Phone number',
                        style: textTheme(context).bodySmall?.copyWith(
                            color: AppColor.adminSettingColor,
                            fontSize: m.width * 0.014),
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
                      controller: userNameCtrl,
                      borderColor: Colors.transparent,
                      fillColor: AppColor.adminTextFieldColor,
                      borderRadius: 4,
                      hint: 'Please enter your username',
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
                          if (value!.number.isEmpty) {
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
                    )
                  ],
                ),
                SizedBox(
                  height: 20,
                ),
                Text(
                  'Bio',
                  style: textTheme(context).bodySmall?.copyWith(
                      color: AppColor.adminSettingColor,
                      fontSize: m.width * 0.014),
                ),
                SizedBox(
                  height: 10,
                ),
                CustomTextFormField(
                  validator: (val) {
                    if (val!.isEmpty) {
                      return 'Please enter a bio';
                    }
                  },
                  autoValidateMode: AutovalidateMode.onUserInteraction,
                  controller: bioCtrl,
                  borderColor: Colors.transparent,
                  fillColor: AppColor.adminTextFieldColor,
                  borderRadius: 4,
                  maxline: 7,
                  hint: 'Write your Bio here e.g your hobbies, interests ETC',
                  hintSize: 12,
                  filled: true,
                  textStyle: textTheme(context).bodySmall?.copyWith(
                      color: colorScheme(context).onSurface, fontSize: 14),
                ),
                SizedBox(
                  height: 20,
                ),
                Row(
                  children: [
                    CustomContainer(
                      onTap: () {
                        if (_formkey.currentState!.validate()) {
                          log('validation Complete');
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
                            fontSize: m.width * 0.012),
                      ),
                    ),
                    SizedBox(
                      width: 15,
                    ),
                    Text(
                      'Reset',
                      style: textTheme(context).bodySmall?.copyWith(
                          color: AppColor.adminSettingColor,
                          fontSize: m.width * 0.014),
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
