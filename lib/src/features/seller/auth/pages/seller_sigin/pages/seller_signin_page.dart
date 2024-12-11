// ignore_for_file: must_be_immutable, override_on_non_overriding_member

import 'dart:developer';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_application_copcup/src/common/constants/app_colors.dart';
import 'package:flutter_application_copcup/src/common/constants/app_images.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_application_copcup/src/common/utils/custom_snack_bar.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_buton.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_container.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_textfield.dart';
import 'package:flutter_application_copcup/src/features/responsible/add_seller/seller_auth_controller/seller_auth_controller.dart';

import 'package:flutter_application_copcup/src/features/seller/auth/seller_provider.dart';
import 'package:flutter_application_copcup/src/features/user/auth/controller/auth_controller.dart';
import 'package:flutter_application_copcup/src/routes/go_router.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:loader_overlay/loader_overlay.dart';
import 'package:provider/provider.dart';

class SellerSigninPage extends StatelessWidget {
  final String role;
  SellerSigninPage({super.key, required this.role});

  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  // Future<void> saveSellerLoginState() async {
  //   SharedPreferences prefs = await SharedPreferences.getInstance();
  //   await prefs.setString('userRole', 'Seller');
  //   await prefs.setBool('isLoggedIn', true);
  // }

  final GlobalKey<FormState> _formkey = GlobalKey<FormState>();
  final authcontroller = AuthController();

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<SellerAuthProvider>(context);
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 18.0),
        child: Form(
          key: _formkey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 10,
              ),
              Text(
                'Let’s Sign In.!',
                style: textTheme(context).headlineMedium!.copyWith(
                    color: AppColor.naviBlueColor, fontWeight: FontWeight.w600),
              ),
              SizedBox(
                height: 10,
              ),
              Text(
                'Fill the information to login account!',
                style: textTheme(context).headlineMedium!.copyWith(
                    color: AppColor.appGreyColor,
                    fontWeight: FontWeight.w600,
                    fontSize: 13),
              ),
              SizedBox(
                height: 40,
              ),
              CustomTextFormField(
                validationType: ValidationType.email,
                autoValidateMode: AutovalidateMode.onUserInteraction,
                hint: 'Email',
                borderRadius: 12,
                hintColor: colorScheme(context).onSurface.withOpacity(.5),
                controller: emailController,
                filled: true,
                fillColor: colorScheme(context).surface,
                borderColor: colorScheme(context).onSurface.withOpacity(.10),
                height: 60,
                focusBorderColor:
                    colorScheme(context).onSurface.withOpacity(.10),
                contentPadding:
                    EdgeInsets.symmetric(vertical: 15, horizontal: 10),
                prefixIcon: Padding(
                  padding: const EdgeInsets.all(15.0),
                  child: SvgPicture.asset(
                    AppIcons.emailIcon,
                    height: 15,
                  ),
                ),
                isDense: true,
              ),
              SizedBox(
                height: 20,
              ),
              CustomTextFormField(
                autoValidateMode: AutovalidateMode.onUserInteraction,
                hint: 'Password',
                validationType: ValidationType.password,
                borderRadius: 12,
                hintColor: colorScheme(context).onSurface.withOpacity(.5),
                controller: passwordController,
                filled: true,
                fillColor: colorScheme(context).surface,
                borderColor: colorScheme(context).onSurface.withOpacity(.10),
                height: 60,
                focusBorderColor:
                    colorScheme(context).onSurface.withOpacity(.10),
                contentPadding:
                    EdgeInsets.symmetric(vertical: 15, horizontal: 10),
                prefixIcon: Padding(
                  padding: const EdgeInsets.all(15.0),
                  child: SvgPicture.asset(
                    AppIcons.lockIcon,
                    height: 19,
                  ),
                ),
                obscureText: provider.visibility,
                suffixIcon: Padding(
                    padding: const EdgeInsets.all(18.0),
                    child: Consumer<SellerAuthProvider>(
                      builder: (context, value, child) {
                        return GestureDetector(
                          onTap: () {
                            value.visibilityChange();
                          },
                          child: Icon(value.visibility == false
                              ? Icons.visibility
                              : Icons.visibility_off),
                        );
                      },
                    )),
                isDense: true,
              ),
              SizedBox(
                height: 25,
              ),
              Row(
                children: [
                  Consumer<SellerAuthProvider>(
                    builder: (context, value, child) => GestureDetector(
                      onTap: () {
                        value.rememberChangeStatus();
                      },
                      child: Container(
                        height: 19,
                        width: 19,
                        child: value.remember == true
                            ? Icon(
                                Icons.check,
                                size: 15,
                              )
                            : SizedBox(),
                        decoration: BoxDecoration(
                            border: Border.all(
                                color: AppColor.appGreenColor, width: 1.5)),
                      ),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 5.0),
                    child: GestureDetector(
                      onTap: () {
                        provider.rememberChangeStatus();
                      },
                      child: Text(
                        'Remember Me',
                        style: textTheme(context)
                            .bodyLarge
                            ?.copyWith(color: AppColor.appGreyColor),
                      ),
                    ),
                  ),
                  Spacer(),
                  TextButton(
                    onPressed: () {
                      context.pushNamed(AppRoute.sellerForgotPassword, extra: {
                        'email': emailController.text,
                        'role': role,
                      });
                    },
                    child: Text(
                      'Forgot Password?',
                      style: textTheme(context)
                          .bodyLarge
                          ?.copyWith(color: AppColor.appGreyColor),
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: 70,
              ),
              CustomButton(
                text: 'Sign In',
                height: 55,
                onPressed: () {
                  final overlay = context.loaderOverlay;

                  if (_formkey.currentState!.validate()) {
                    authcontroller.rememberMe
                        ? TextInput.finishAutofillContext()
                        : null;
                    final overlay = context.loaderOverlay;

                    overlay.show();
                    authcontroller.loginUser(
                      email: emailController.text.trim(),
                      password: passwordController.text.trim(),
                      onSuccess: (message) async {
                        overlay.hide();
                        showSnackbar(message: 'Sucess$message');
                        Provider.of<SellerAuthController>(context,
                                listen: false)
                            .getSellerData();
                        String? fcmToken =
                            await FirebaseMessaging.instance.getToken();
                        log('FcmToken${fcmToken}');
                        context.pushReplacementNamed(AppRoute.sellerBottomBar);
                      },
                      onError: (error) {
                        showSnackbar(message: error, isError: true);
                      },
                    );
                  }
                },
                backgroundColor: colorScheme(context).secondary,
                iconColor: colorScheme(context).secondary,
              ),
              SizedBox(
                height: 20,
              ),
              Center(
                child: Text(
                  'Or Continue With',
                  style: textTheme(context)
                      .labelLarge
                      ?.copyWith(fontWeight: FontWeight.w400, fontSize: 12),
                ),
              ),
              SizedBox(
                height: 20,
              ),
              Column(
                children: List.generate(2, (index) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 10.0),
                    child: CustomContainer(
                      onTap: () {},
                      height: 50,
                      width: MediaQuery.of(context).size.width * 1,
                      borderColor: AppColor.appGreyColor.withOpacity(.3),
                      borderRadius: 30,
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 12.0),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            SvgPicture.asset(
                              index == 0
                                  ? AppIcons.googleIcon
                                  : AppIcons.appleIcon,
                              height: 20,
                            ),
                            Text(
                              index == 0
                                  ? 'Continue with Google'
                                  : 'Continue with Apple',
                              style: textTheme(context).bodyMedium?.copyWith(
                                    color: AppColor.appGreyColor,
                                    fontWeight: FontWeight.w800,
                                  ),
                            ),
                            SizedBox(
                              width: 0,
                            )
                          ],
                        ),
                      ),
                    ),
                  );
                }),
              )
            ],
          ),
        ),
      ),
    );
  }
}
