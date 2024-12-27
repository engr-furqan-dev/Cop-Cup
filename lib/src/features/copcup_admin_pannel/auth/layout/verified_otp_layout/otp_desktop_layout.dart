// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'dart:developer';
import 'dart:ui';

import 'package:flutter_application_copcup/src/common/constants/app_images.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_application_copcup/src/common/constants/static_data.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_container.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/auth/admin_auth_controller/admin_auth_controller.dart';
import 'package:flutter_application_copcup/src/routes/go_router.dart';
import 'package:go_router/go_router.dart';
import 'package:otp_text_field/otp_text_field.dart';
import 'package:otp_text_field/style.dart';
// import 'dart:html' as html;

class OtpDesktopLayoutPage extends StatelessWidget {
  final String email;
  OtpDesktopLayoutPage({super.key, required this.email});

  TextEditingController emailCtrl = TextEditingController();
  TextEditingController passwordCtrl = TextEditingController();
  OtpFieldController otpFieldController = OtpFieldController();

  final _formKey = GlobalKey<FormState>();
  String pinCode = "";
  final AdminAuthControllers adminAuthController = AdminAuthControllers();
  @override
  Widget build(BuildContext context) {
    var m = MediaQuery.of(context).size;
    return Scaffold(
      body: Column(
        children: [
          CustomContainer(
            height: m.height,
            width: m.width,
            image: DecorationImage(
                image: AssetImage(AppImages.adminLoginImage),
                fit: BoxFit.cover),
            child: Center(
              child: Align(
                alignment: Alignment.centerRight,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(24),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 3, sigmaY: 3),
                    child: CustomContainer(
                      width: m.width * 0.35,
                      padding:
                          EdgeInsets.symmetric(vertical: 10, horizontal: 20),
                      borderRadius: 24,
                      margin: EdgeInsets.only(right: 50),
                      color: colorScheme(context).surface.withOpacity(.15),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20.0),
                        child: SingleChildScrollView(
                          child: Form(
                            key: _formKey,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  'OTP Verification desktop',
                                  style:
                                      textTheme(context).titleMedium?.copyWith(
                                            color: colorScheme(context).surface,
                                            fontWeight: FontWeight.w700,
                                            fontSize: m.width * .015,
                                          ),
                                ),
                                SizedBox(
                                  height: 10,
                                ),
                                Text(
                                  'We sent a reset link to your email,\nenter 4 digit code that mentioned in the email',
                                  style:
                                      textTheme(context).titleMedium?.copyWith(
                                            color: colorScheme(context)
                                                .surface
                                                .withOpacity(.8),
                                            fontWeight: FontWeight.w400,
                                            fontSize: m.width * .01,
                                          ),
                                ),
                                SizedBox(
                                  height: 20,
                                ),
                                OTPTextField(
                                  obscureText: true,
                                  controller: otpFieldController,
                                  length: 6,
                                  width: MediaQuery.of(context).size.width,
                                  fieldWidth: m.width * 0.045,
                                  isDense: false,
                                  outlineBorderRadius: 12,
                                  spaceBetween: 6,
                                  contentPadding: EdgeInsets.symmetric(
                                      vertical: m.width * 0.011, horizontal: 0),
                                  style: TextStyle(
                                    fontSize: 17,
                                    color: colorScheme(context).surface,
                                  ),
                                  textFieldAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  otpFieldStyle: OtpFieldStyle(
                                    enabledBorderColor:
                                        colorScheme(context).surface,
                                    borderColor: colorScheme(context).surface,
                                    focusBorderColor:
                                        colorScheme(context).surface,
                                    errorBorderColor:
                                        colorScheme(context).error,
                                    disabledBorderColor:
                                        colorScheme(context).surface,
                                    backgroundColor: Colors.transparent,
                                  ),
                                  fieldStyle: FieldStyle.box,
                                  onChanged: (pin) {
                                    pinCode = pin;
                                    log("Current PIN: $pin");
                                  },
                                  onCompleted: (pin) {
                                    pinCode = pin;
                                    log("Completed: $pin");
                                  },
                                ),
                                SizedBox(
                                  height: 40,
                                ),
                                CustomContainer(
                                  borderRadius: 100,
                                  onTap: () async {
                                    if (pinCode.length == 6) {
                                      await adminAuthController.verifyAdminOtp(
                                        email: email,
                                        otpCode: pinCode,
                                        context: context,
                                        onError: (error) {
                                          log("OTP Verification Failed: $error");
                                          ScaffoldMessenger.of(context)
                                              .showSnackBar(
                                            SnackBar(
                                              content: Text(
                                                  "Invalid OTP: Please try again."),
                                              backgroundColor:
                                                  colorScheme(context).error,
                                            ),
                                          );
                                        },
                                        onSuccess: (message) async {
                                          log("OTP Verification Success: $message");
                                          String accesstoken =
                                              StaticData.accessToken;

                                          // html.window
                                          //         .localStorage['accessToken'] =
                                          //     accesstoken;
                                          // html.window.localStorage['userId'] =
                                          StaticData.userId.toString();
                                          StaticData.saveLoginStatus(true);
                                          context.pushNamed(
                                            AppRoute.adminDashboard,
                                          );
                                          ScaffoldMessenger.of(context)
                                              .showSnackBar(
                                            SnackBar(
                                              content: Text(message),
                                              backgroundColor:
                                                  colorScheme(context).primary,
                                            ),
                                          );
                                        },
                                      );
                                    }
                                  },
                                  width: m.width * 0.13,
                                  color: colorScheme(context).secondary,
                                  padding: EdgeInsets.symmetric(vertical: 10),
                                  child: Center(
                                    child: Text(
                                      'Verify',
                                      style: textTheme(context)
                                          .titleMedium
                                          ?.copyWith(
                                            color: colorScheme(context).surface,
                                            fontWeight: FontWeight.w500,
                                            fontSize: m.width * .014,
                                          ),
                                    ),
                                  ),
                                ),
                                SizedBox(
                                  height: 8,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
