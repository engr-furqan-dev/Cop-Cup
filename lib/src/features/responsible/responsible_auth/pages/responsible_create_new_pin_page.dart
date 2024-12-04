// ignore_for_file: must_be_immutable
import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/app_colors.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_application_copcup/src/common/utils/custom_snack_bar.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_buton.dart';
import 'package:flutter_application_copcup/src/common/widgets/app_bar/app_bar.dart';
import 'package:flutter_application_copcup/src/features/responsible/responsible_auth/responsible_auth_controller/responsible_auth_controller.dart';
import 'package:flutter_application_copcup/src/features/user/profile/provider/user_data_provider.dart';
import 'package:flutter_application_copcup/src/routes/go_router.dart';

import 'package:go_router/go_router.dart';
import 'package:otp_text_field/otp_text_field.dart';
import 'package:otp_text_field/style.dart';
import 'package:provider/provider.dart';

class ResponsibleCreateNewPinPage extends StatefulWidget {
  const ResponsibleCreateNewPinPage({
    super.key,
  });

  @override
  State<ResponsibleCreateNewPinPage> createState() =>
      _ResponsibleCreateNewPinPageState();
}

class _ResponsibleCreateNewPinPageState
    extends State<ResponsibleCreateNewPinPage> {
  OtpFieldController otpFieldController = OtpFieldController();
  String otp = "";
  final ResponsibleAuthController responsibleAuthController =
      ResponsibleAuthController();
  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      getUsers();
    });

    super.initState();
  }

  getUsers() async {
    final provider = Provider.of<UserDataProvider>(context, listen: false);
    await provider.getUsersData();
    print(provider.user);
  }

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
              Consumer<UserDataProvider>(builder: (context, provider, child) {
                return CustomButton(
                  text: 'Continue',
                  onPressed: () {
                    if (otp.length == 4) {
                      responsibleAuthController.verifyOtp(
                          email: provider.user!.email,
                          onSuccess: (message) {
                            log("Sucess$message");
                            context.pushNamed(AppRoute.responsiblesignInPage);
                          },
                          onError: (error) {
                            log("Error$error");
                          },
                          context: context,
                          otpCode: otp);
                    } else {
                      log("Invalid OTP: Please enter a valid 6-digit OTP.");
                      showSnackbar(
                          message: "Please enter a valid 6-digit OTP.",
                          isError: true);
                    }
                  },
                  backgroundColor: colorScheme(context).secondary,
                  iconColor: colorScheme(context).secondary,
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}
