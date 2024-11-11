// ignore_for_file: must_be_immutable
import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/app_colors.dart';
import 'package:flutter_application_copcup/src/common/constants/app_images.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_buton.dart';
import 'package:flutter_application_copcup/src/features/responsible/app_bar/app_bar.dart';
import 'package:flutter_application_copcup/src/routes/go_router.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:otp_text_field/otp_text_field.dart';
import 'package:otp_text_field/style.dart';

class ResponsibleOtpEnterPage extends StatelessWidget {
  ResponsibleOtpEnterPage({super.key});

  OtpFieldController otpFieldController = OtpFieldController();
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
              contentPadding: EdgeInsets.symmetric(vertical: 13, horizontal: 0),
              style: TextStyle(fontSize: 17),
              textFieldAlignment: MainAxisAlignment.spaceEvenly,
              fieldStyle: FieldStyle.box,
              onChanged: (pin) {
                log("Current PIN: $pin");
              },
              onCompleted: (pin) {
                log("Completed: $pin");
              },
            ),
            SizedBox(
              height: 130,
            ),
            CustomButton(
              text: 'Continue',
              onPressed: () {
                showDialog(
                    context: context,
                    builder: (BuildContext context) {
                      return Dialog(
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20.0)),
                        child: Container(
                          height: 380,
                          width: 320,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Center(
                                child: Image.asset(
                                  AppImages.successOtpImage,
                                  height: 142,
                                  width: 139,
                                ),
                              ),
                              Text(
                                "Congratulations",
                                style: textTheme(context).titleLarge?.copyWith(
                                    color: colorScheme(context)
                                        .onSurface
                                        .withOpacity(0.8),
                                    fontSize: 24,
                                    fontWeight: FontWeight.w600),
                              ),
                              SizedBox(
                                height: 20,
                              ),
                              Text(
                                "Seller account has been created",
                                style: textTheme(context).bodyLarge?.copyWith(
                                    color: colorScheme(context)
                                        .onSurface
                                        .withOpacity(0.5),
                                    fontWeight: FontWeight.w500),
                              ),
                              SpinKitFadingCircle(
                                color: colorScheme(context)
                                    .onSurface
                                    .withOpacity(0.6),
                                size: 50.0,
                              ),
                            ],
                          ),
                        ),
                      );
                    });
                Future.delayed(Duration(seconds: 4), () {
                  context.pop(context);
                  context.pushReplacementNamed(AppRoute.responsibleBottomBar);
                });
              },
              backgroundColor: colorScheme(context).secondary,
              iconColor: colorScheme(context).secondary,
            ),
          ],
        ),
      ),
    );
  }
}
