import 'package:flutter/material.dart'; // ignore_for_file: must_be_immutable, override_on_non_overriding_member, unused_field

import 'package:flutter_application_copcup/src/common/constants/app_colors.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'dart:developer';
import 'package:flutter_application_copcup/src/common/constants/app_images.dart';
import 'package:flutter_application_copcup/src/common/utils/validations.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_container.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_textfield.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/admin_dashboard/provider/admin_dashboard_controller.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/create_event_page/controller/create_event_controller.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/user_management/controller/user_manage_controller.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:dotted_border/dotted_border.dart';

import 'package:provider/provider.dart';

class CreateEventTabletLayout extends StatelessWidget {
  CreateEventTabletLayout({super.key});

  TextEditingController addressCtrl = TextEditingController();
  TextEditingController eventDetailsCtrl = TextEditingController();

  TextEditingController nameCtrl = TextEditingController();

  TextEditingController emailCtrl = TextEditingController();

  TextEditingController phoneNumberCtrl = TextEditingController();

  final UserManageController userManageController = UserManageController();
  final AdminDashboardController adminDashboardController =
      AdminDashboardController();

  final _formkey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    var m = MediaQuery.of(context).size;
    return Expanded(
      child: SingleChildScrollView(
        child: Form(
          key: _formkey,
          child: Padding(
            padding: const EdgeInsets.only(left: 15.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Event picture',
                ),
                SizedBox(
                  height: 10,
                ),
                DottedBorder(
                  borderType: BorderType.RRect,
                  radius: Radius.circular(18),
                  dashPattern: [8, 4],
                  strokeWidth: 1,
                  child: Consumer<CreateEventController>(
                    builder: (context, value, child) => CustomContainer(
                      onTap: () {
                        value.pickImage();
                        log('--------');
                      },
                      borderRadius: 18,
                      height: m.height * 0.15,
                      width: 120,
                      color: Color(0xffEDF2F6),
                      image: value.image != null
                          ? DecorationImage(
                              image: MemoryImage(value.image!),
                              fit: BoxFit.cover)
                          : null,
                      // borderColor: AppColor.adminSettingColor,
                      child: value.image != null
                          ? SizedBox()
                          : GestureDetector(
                              child: Column(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceEvenly,
                                children: [
                                  SvgPicture.asset(
                                    AppIcons.adminGalleryIcon,
                                    height: 20,
                                  ),
                                  Text(
                                    'Upload your\nphoto',
                                    textAlign: TextAlign.center,
                                    style: textTheme(context)
                                        .bodySmall
                                        ?.copyWith(
                                            color: AppColor.adminSettingColor,
                                            fontSize: 10),
                                  )
                                ],
                              ),
                            ),
                    ),
                  ),
                ),
                SizedBox(
                  height: 20,
                ),
                Divider(
                  color: Color(0xffEDF2F6),
                  thickness: 1.2,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        'Event name',
                        style: textTheme(context).bodySmall?.copyWith(
                            color: AppColor.adminSettingColor,
                            fontSize: m.width * .014),
                      ),
                    ),
                    SizedBox(
                      width: 10,
                    ),
                    Expanded(
                      child: Text(
                        'Category',
                        style: textTheme(context).bodySmall?.copyWith(
                            color: AppColor.adminSettingColor,
                            fontSize: m.width * .014),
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
                      hint: 'Please enter your Event full name',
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
                      hint: 'Please enter your category',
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
                        'Time ',
                        style: textTheme(context).bodySmall?.copyWith(
                            color: AppColor.adminSettingColor,
                            fontSize: m.width * .014),
                      ),
                    ),
                    SizedBox(
                      width: 10,
                    ),
                    Expanded(
                      child: Text(
                        'Date',
                        style: textTheme(context).bodySmall?.copyWith(
                            color: AppColor.adminSettingColor,
                            fontSize: m.width * .014),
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
                        child: Consumer<CreateEventController>(
                      builder: (context, getTime, child) => GestureDetector(
                        onTap: () {
                          getTime.pickTime(context);
                        },
                        child: CustomTextFormField(
                          isEnabled: false,
                          autoValidateMode: AutovalidateMode.onUserInteraction,
                          validator: (value) => Validation.fieldValidation(
                              value, 'Please enter enent Time'),
                          controller: getTime.eventTimeCtrl,
                          borderColor: Colors.transparent,
                          fillColor: AppColor.adminTextFieldColor,
                          borderRadius: 4,
                          hint: 'Please enter event time',
                          hintSize: 12,
                          filled: true,
                          textStyle: textTheme(context).bodySmall?.copyWith(
                              color: colorScheme(context).onSurface,
                              fontSize: 14),
                        ),
                      ),
                    )),
                    SizedBox(
                      width: 10,
                    ),
                    Expanded(
                        child: Consumer<CreateEventController>(
                      builder: (context, value, child) => GestureDetector(
                        onTap: () {
                          value.pickDate(context);
                          log('---------date dialoue');
                        },
                        child: CustomTextFormField(
                          isEnabled: false,
                          autoValidateMode: AutovalidateMode.onUserInteraction,
                          validator: (value) => Validation.fieldValidation(
                              value, 'Please enter event date'),
                          controller: value.eventDateCtrl,
                          borderColor: Colors.transparent,
                          fillColor: AppColor.adminTextFieldColor,
                          borderRadius: 4,
                          hint: 'Please enter event Date',
                          hintSize: 12,
                          filled: true,
                          textStyle: textTheme(context).bodySmall?.copyWith(
                              color: colorScheme(context).onSurface,
                              fontSize: 14),
                        ),
                      ),
                    )),
                  ],
                ),
                SizedBox(
                  height: 20,
                ),
                Text(
                  'Address',
                  style: textTheme(context).bodySmall?.copyWith(
                      color: AppColor.adminSettingColor,
                      fontSize: m.width * .014),
                ),
                SizedBox(
                  height: 10,
                ),
                Row(
                  children: [
                    Expanded(
                      child: CustomTextFormField(
                        autoValidateMode: AutovalidateMode.onUserInteraction,
                        validationType: ValidationType.address,
                        controller: addressCtrl,
                        borderColor: Colors.transparent,
                        fillColor: AppColor.adminTextFieldColor,
                        borderRadius: 4,
                        hint: 'Please enter your Address',
                        hintSize: 12,
                        filled: true,
                        textStyle: textTheme(context).bodySmall?.copyWith(
                            color: colorScheme(context).onSurface,
                            fontSize: 14),
                      ),
                    ),
                    Expanded(child: SizedBox())
                  ],
                ),
                SizedBox(
                  height: 20,
                ),
                Text(
                  'Event Details',
                  style: textTheme(context).bodySmall?.copyWith(
                      color: AppColor.adminSettingColor,
                      fontSize: m.width * .014),
                ),
                SizedBox(
                  height: 20,
                ),
                CustomTextFormField(
                  autoValidateMode: AutovalidateMode.onUserInteraction,
                  validator: (value) => Validation.fieldValidation(
                      value, 'Please enter event details'),
                  controller: eventDetailsCtrl,
                  borderColor: Colors.transparent,
                  fillColor: AppColor.adminTextFieldColor,
                  maxline: 6,
                  borderRadius: 4,
                  hint: 'Write your event details...',
                  hintSize: 12,
                  filled: true,
                  textStyle: textTheme(context).bodySmall?.copyWith(
                      color: colorScheme(context).onSurface, fontSize: 14),
                ),
                SizedBox(
                  height: 20,
                ),
                Align(
                  alignment: Alignment.centerRight,
                  child: CustomContainer(
                    onTap: () {
                      if (_formkey.currentState!.validate()) {
                        log('validation complete');
                      }
                    },
                    color: colorScheme(context).secondary,
                    borderRadius: 100,
                    padding: EdgeInsets.symmetric(horizontal: 30, vertical: 10),
                    child: Text(
                      'Update Event',
                      style: textTheme(context).bodyMedium?.copyWith(
                          color: colorScheme(context).surface,
                          fontWeight: FontWeight.w600,
                          fontSize: m.width * 0.014),
                    ),
                  ),
                ),
                SizedBox(
                  height: 20,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
