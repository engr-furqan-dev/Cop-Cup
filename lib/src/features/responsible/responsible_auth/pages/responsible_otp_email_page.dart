import 'dart:developer';

import 'package:flutter/material.dart';

import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_app_bar.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_buton.dart';
import 'package:flutter_application_copcup/src/features/user/auth/controller/auth_controller.dart';
import 'package:flutter_application_copcup/src/routes/go_router.dart';
import 'package:go_router/go_router.dart';
import 'package:otp_text_field/otp_field.dart';
import 'package:otp_text_field/style.dart';

class ResponsibleOtpEmailPage extends StatefulWidget {
  final String email;
  final String role;
  const ResponsibleOtpEmailPage({
    super.key,
    required this.email,
    required this.role,
  });

  @override
  State<ResponsibleOtpEmailPage> createState() =>
      _ResponsibleOtpEmailPageState();
}

class _ResponsibleOtpEmailPageState extends State<ResponsibleOtpEmailPage> {
  OtpFieldController otpFieldController = OtpFieldController();
  final authcontroller = AuthController();
  String otpEnter = "";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: "OTP Verification",
        onLeadingPressed: () {
          context.pop();
        },
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "We sent a reset link to your email, enter 4 digit code that mentioned in the email",
              style: textTheme(context).bodyLarge?.copyWith(
                  color: colorScheme(context).onSurface.withOpacity(0.6),
                  fontWeight: FontWeight.w700),
            ),
            SizedBox(
              height: 100,
            ),
            OTPTextField(
              obscureText: true,
              controller: otpFieldController,
              length: 6,
              width: MediaQuery.of(context).size.width,
              fieldWidth: 45,
              isDense: false,
              outlineBorderRadius: 12,
              spaceBetween: 6,
              contentPadding: EdgeInsets.symmetric(vertical: 13, horizontal: 0),
              style: TextStyle(fontSize: 17),
              textFieldAlignment: MainAxisAlignment.spaceEvenly,
              fieldStyle: FieldStyle.box,
              onChanged: (pin) {
                otpEnter = pin;
                log("Current PIN: $pin");
              },
              onCompleted: (pin) {
                otpEnter = pin;
                log("Completed: $pin");
              },
            ),
            const SizedBox(height: 120),
            CustomButton(
              iconColor: colorScheme(context).secondary,
              arrowCircleColor: colorScheme(context).surface,
              text: 'Verify',
              backgroundColor: colorScheme(context).secondary,
              onPressed: () async {
                if (otpEnter.length == 6) {
                  await authcontroller.verifyOtpforgotPassword(
                    email: widget.email,
                    token: otpEnter,
                    context: context,
                    onError: (error) {
                      log("OTP Verification Failed: $error");
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text("Invalid OTP: Please try again."),
                          backgroundColor: colorScheme(context).error,
                        ),
                      );
                    },
                    onSuccess: (message) {
                      log("OTP Verification Success: $message");
                      context.pushNamed(AppRoute.responsibleChangePasswordPage,
                          extra: {
                            'email': widget.email,
                            'token': otpEnter,
                            'role': widget.role
                          });
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(message),
                          backgroundColor: colorScheme(context).primary,
                        ),
                      );
                    },
                  );
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
