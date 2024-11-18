import 'dart:developer';

import 'package:flutter/material.dart';

import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_app_bar.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_buton.dart';
import 'package:flutter_application_copcup/src/routes/go_router.dart';
import 'package:go_router/go_router.dart';
import 'package:otp_text_field/otp_field.dart';
import 'package:otp_text_field/style.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class OtpVerifyWithEmailPage extends StatefulWidget {
  final String? userEmail;
  const OtpVerifyWithEmailPage({super.key, this.userEmail});

  @override
  State<OtpVerifyWithEmailPage> createState() => _OtpVerifyWithEmailPageState();
}

class _OtpVerifyWithEmailPageState extends State<OtpVerifyWithEmailPage> {
  OtpFieldController otpFieldController = OtpFieldController();
  String otpCode = "";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: AppLocalizations.of(context)!.otpVerificationTitle,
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
              AppLocalizations.of(context)!.otpVerificationInstruction,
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
              length: 4,
              width: MediaQuery.of(context).size.width,
              fieldWidth: 75,
              isDense: false,
              outlineBorderRadius: 12,
              spaceBetween: 6,
              contentPadding: EdgeInsets.symmetric(vertical: 13, horizontal: 0),
              style: TextStyle(fontSize: 17),
              textFieldAlignment: MainAxisAlignment.spaceEvenly,
              fieldStyle: FieldStyle.box,
              onChanged: (pin) {
                otpCode = pin;
                log("Current PIN: $pin");
              },
              onCompleted: (pin) {
                otpCode = pin;
                log("Completed: $pin");
              },
            ),
            const SizedBox(height: 120),
            CustomButton(
              iconColor: colorScheme(context).primary,
              arrowCircleColor: colorScheme(context).surface,
              text: AppLocalizations.of(context)!.verifyButtonText,
              backgroundColor: colorScheme(context).primary,
              onPressed: () {
                if (otpCode.length == 4) {
                  context.pushNamed(AppRoute.changePasswordPage);
                } else {
                  log("Invalid OTP: Please enter a 4-digit code.");

                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text("Please enter a 4-digit OTP."),
                      backgroundColor: colorScheme(context).error,
                    ),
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
