import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_application_copcup/src/common/constants/app_colors.dart';
import 'package:flutter_application_copcup/src/common/constants/app_images.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_buton.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:otp_text_field/otp_field.dart';
import 'package:otp_text_field/otp_field_style.dart';
import 'package:otp_text_field/style.dart';

class SellerCreatePinPage extends StatelessWidget {
  SellerCreatePinPage({super.key});
  OtpFieldController otpFieldController = OtpFieldController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
          preferredSize: Size(double.infinity, 80),
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: 10.0),
            child: Row(
              children: [
                SizedBox(
                  width: 20,
                ),
                SvgPicture.asset(
                  AppIcons.backIcon,
                ),
                SizedBox(
                  width: 10,
                ),
                Text(
                  'Create New Pin',
                  style: textTheme(context).bodyMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: AppColor.naviBlueColor,
                      fontSize: 18),
                ),
              ],
            ),
          )),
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
              height: 130,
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
              onPressed: () {},
              iconColor: colorScheme(context).secondary,
            ),
          ],
        ),
      ),
    );
  }
}
