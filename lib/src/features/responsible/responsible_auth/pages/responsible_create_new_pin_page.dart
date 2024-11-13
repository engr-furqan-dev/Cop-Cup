// ignore_for_file: must_be_immutable
import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/app_colors.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_buton.dart';
import 'package:flutter_application_copcup/src/common/widgets/app_bar/app_bar.dart';
import 'package:flutter_application_copcup/src/routes/go_router.dart';
import 'package:go_router/go_router.dart';
import 'package:otp_text_field/otp_text_field.dart';
import 'package:otp_text_field/style.dart';

class ResponsibleCreateNewPinPage extends StatefulWidget {
  const ResponsibleCreateNewPinPage({super.key});

  @override
  State<ResponsibleCreateNewPinPage> createState() =>
      _ResponsibleCreateNewPinPageState();
}

class _ResponsibleCreateNewPinPageState
    extends State<ResponsibleCreateNewPinPage> {
  OtpFieldController otpFieldController = OtpFieldController();
  String otp = "";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: ResponsibleAppBar(
        title: 'Create New Pin',
        onLeadingPressed: () {
          context.pop();
        },
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Add a Pin Number to Make Your Account \nmore Secure',
                style: textTheme(context).bodySmall?.copyWith(
                    color: AppColor.appGreyColor, fontWeight: FontWeight.w500),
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
                contentPadding:
                    EdgeInsets.symmetric(vertical: 13, horizontal: 0),
                style: TextStyle(fontSize: 17),
                textFieldAlignment: MainAxisAlignment.spaceEvenly,
                fieldStyle: FieldStyle.box,
                onChanged: (pin) {
                  otp = pin;
                  log("Current PIN: $pin");
                },
                onCompleted: (pin) {
                  otp = pin;
                  log("Completed: $pin");
                },
              ),
              SizedBox(
                height: 130,
              ),
              CustomButton(
                text: 'Continue',
                onPressed: () {
                  if (otp.length == 4) {
                    context.pushNamed(AppRoute.responsibleBottomBar);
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
                backgroundColor: colorScheme(context).secondary,
                iconColor: colorScheme(context).secondary,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
