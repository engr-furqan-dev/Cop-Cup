import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/app_colors.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_container.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_switch.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_textfield.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/admin_dashboard/provider/admin_dashboard_controller.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/user_management/controller/user_manage_controller.dart';
import 'package:provider/provider.dart';

// ignore: must_be_immutable
class MobileLoginSecurityPage extends StatelessWidget {
  MobileLoginSecurityPage({super.key});

  TextEditingController oldPasswrdCtrl = TextEditingController();

  TextEditingController newPasswrdCtrl = TextEditingController();

  TextEditingController confirmPasswrdCtrl = TextEditingController();
  final UserManageController userManageController = UserManageController();
  final _formkey = GlobalKey<FormState>();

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
                'Verify old Password',
                style: textTheme(context).bodySmall?.copyWith(
                    color: AppColor.adminSettingColor,
                    fontSize: m.width * 0.03),
              ),
              SizedBox(
                height: 10,
              ),
              CustomTextFormField(
                validationType: ValidationType.password,
                autoValidateMode: AutovalidateMode.onUserInteraction,
                controller: oldPasswrdCtrl,
                borderColor: Colors.transparent,
                fillColor: AppColor.adminTextFieldColor,
                borderRadius: 4,
                hint: 'Please enter your password',
                hintSize: 12,
                filled: true,
                textStyle: textTheme(context)
                    .bodySmall
                    ?.copyWith(color: colorScheme(context).onSurface),
              ),
              SizedBox(
                height: 10,
              ),
              InkWell(
                child: Text(
                  'Change Password',
                  style: textTheme(context).bodySmall?.copyWith(
                      color: Color(0xff385200), fontSize: m.width * 0.03),
                ),
              ),
              SizedBox(
                height: 10,
              ),
              Text(
                'New Password',
                style: textTheme(context).bodySmall?.copyWith(
                    color: AppColor.adminSettingColor,
                    fontSize: m.width * 0.03),
              ),
              SizedBox(
                height: 10,
              ),
              CustomTextFormField(
                validationType: ValidationType.password,
                autoValidateMode: AutovalidateMode.onUserInteraction,
                controller: newPasswrdCtrl,
                borderColor: Colors.transparent,
                fillColor: AppColor.adminTextFieldColor,
                borderRadius: 4,
                hint: 'Please enter your new password',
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
                'Confirm Password',
                style: textTheme(context).bodySmall?.copyWith(
                    color: AppColor.adminSettingColor,
                    fontSize: m.width * 0.03,
                    fontWeight: FontWeight.w500),
              ),
              SizedBox(
                height: 10,
              ),
              CustomTextFormField(
                validator: (val) {
                  if (val!.isEmpty) {
                    return 'Please enter a password';
                  } else if (newPasswrdCtrl.text != val) {
                    return 'Password not match ?';
                  }
                  return null;
                },
                autoValidateMode: AutovalidateMode.onUserInteraction,
                controller: confirmPasswrdCtrl,
                borderColor: Colors.transparent,
                fillColor: AppColor.adminTextFieldColor,
                borderRadius: 4,
                hint: 'Confirm your new password',
                hintSize: 12,
                filled: true,
                textStyle: textTheme(context).bodySmall?.copyWith(
                      color: colorScheme(context).onSurface,
                    ),
              ),
              SizedBox(
                height: 30,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      'recommended: Require 2 factor authentication for every login attempt?',
                      style: textTheme(context).bodySmall?.copyWith(
                          color: AppColor.adminSettingColor,
                          fontSize: m.width * 0.03),
                    ),
                  ),
                  Consumer<AdminDashboardController>(
                    builder: (context, value, child) => CustomSwitch(
                      value: value.switchToggle,
                      inActiveTrackColor: colorScheme(context).error,
                      onChanged: (val) {
                        value.switchValueaUpdate();
                      },
                    ),
                  )
                ],
              ),
              SizedBox(height: m.height * 0.1),
              Row(
                children: [
                  CustomContainer(
                    onTap: () async {
                      if (_formkey.currentState!.validate()) {
                        // Call the change password method
                        bool success =
                            await userManageController.changePassword(
                          current_password: oldPasswrdCtrl.text,
                          newPassword: newPasswrdCtrl.text,
                          new_password_confirmation: confirmPasswrdCtrl.text,
                        );

                        if (success) {
                          // Handle success, e.g., show a success message
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                                content: Text('Password updated successfully')),
                          );
                        } else {
                          // Handle failure, e.g., show an error message
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                                content: Text('Failed to update password')),
                          );
                        }
                      }
                    },
                    color: colorScheme(context).secondary,
                    borderRadius: 100,
                    padding: EdgeInsets.symmetric(horizontal: 15, vertical: 7),
                    child: Text(
                      'Update Profile',
                      style: textTheme(context).bodySmall?.copyWith(
                          color: colorScheme(context).surface,
                          fontWeight: FontWeight.w600,
                          fontSize: m.width * 0.035),
                    ),
                  ),
                  SizedBox(
                    width: 15,
                  ),
                  InkWell(
                    child: Text(
                      'Reset',
                      style: textTheme(context).bodySmall?.copyWith(
                          color: AppColor.adminSettingColor,
                          fontSize: m.width * 0.035),
                    ),
                  )
                ],
              ),
            ],
          ),
        ),
      ),
    ));
  }
}
