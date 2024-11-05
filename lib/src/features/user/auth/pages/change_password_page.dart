// ignore_for_file: unused_local_variable

import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/app_images.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_app_bar.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_buton.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_textfield.dart';
import 'package:flutter_application_copcup/src/features/user/auth/provider/password_visibility_provider.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class ChangePasswordPage extends StatelessWidget {
  const ChangePasswordPage({super.key});

  @override
  Widget build(BuildContext context) {
    final oldPassword = TextEditingController();
    final newPassword = TextEditingController();
    final reEnterPassword = TextEditingController();
    final visibilityProvider = Provider.of<PasswordVisibilityProvider>(context);
    return Scaffold(
      appBar: CustomAppBar(
        title: "Change Password",
        onLeadingPressed: () {
          context.pop();
        },
      ),
      body: Padding(
          padding: const EdgeInsets.all(25),
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(
              "Old Password",
              style: textTheme(context).titleSmall?.copyWith(
                  color: colorScheme(context).onSurface,
                  fontWeight: FontWeight.w500),
            ),
            const SizedBox(
              height: 20,
            ),
            CustomTextFormField(
              obscureText: visibilityProvider.isObscured,
              hint: 'Password',
              autoValidateMode: AutovalidateMode.onUserInteraction,
              validationType: ValidationType.password,
              borderRadius: 12,
              hintColor: colorScheme(context).onSurface.withOpacity(0.8),
              controller: oldPassword,
              filled: true,
              fillColor: colorScheme(context).surface,
              borderColor: colorScheme(context).onSurface.withOpacity(.10),
              height: 60,
              focusBorderColor: colorScheme(context).onSurface.withOpacity(.10),
              contentPadding:
                  const EdgeInsets.symmetric(vertical: 20, horizontal: 10),
              prefixIcon: Padding(
                padding: const EdgeInsets.all(15.0),
                child: SvgPicture.asset(
                  AppIcons.lockIcon,
                  height: 19,
                ),
              ),
              suffixIcon: Padding(
                padding: const EdgeInsets.all(15.0),
                child: GestureDetector(
                  onTap: () {
                    visibilityProvider.toggleVisibility();
                  },
                  child: visibilityProvider.isObscured
                      ? Icon(
                          Icons.visibility_off_outlined,
                          color:
                              colorScheme(context).onSurface.withOpacity(0.8),
                        )
                      : Icon(
                          Icons.visibility_outlined,
                          color:
                              colorScheme(context).onSurface.withOpacity(0.8),
                        ),
                ),
              ),
              isDense: true,
            ),
            const SizedBox(
              height: 30,
            ),
            Text(
              "New Password",
              style: textTheme(context).titleSmall?.copyWith(
                  color: colorScheme(context).onSurface,
                  fontWeight: FontWeight.w500),
            ),
            const SizedBox(
              height: 20,
            ),
            CustomTextFormField(
              obscureText: visibilityProvider.isObscured,
              hint: 'Password',
              autoValidateMode: AutovalidateMode.onUserInteraction,
              validationType: ValidationType.password,
              borderRadius: 12,
              hintColor: colorScheme(context).onSurface.withOpacity(0.8),
              controller: newPassword,
              filled: true,
              fillColor: colorScheme(context).surface,
              borderColor: colorScheme(context).onSurface.withOpacity(.10),
              height: 60,
              focusBorderColor: colorScheme(context).onSurface.withOpacity(.10),
              contentPadding:
                  const EdgeInsets.symmetric(vertical: 20, horizontal: 10),
              prefixIcon: Padding(
                padding: const EdgeInsets.all(15.0),
                child: SvgPicture.asset(
                  AppIcons.lockIcon,
                  height: 19,
                ),
              ),
              suffixIcon: Padding(
                padding: const EdgeInsets.all(15.0),
                child: GestureDetector(
                  onTap: () {
                    visibilityProvider.toggleVisibility();
                  },
                  child: visibilityProvider.isObscured
                      ? Icon(
                          Icons.visibility_off_outlined,
                          color:
                              colorScheme(context).onSurface.withOpacity(0.8),
                        )
                      : Icon(
                          Icons.visibility_outlined,
                          color:
                              colorScheme(context).onSurface.withOpacity(0.8),
                        ),
                ),
              ),
              isDense: true,
            ),
            const SizedBox(
              height: 30,
            ),
            Text(
              "Re_enter Password",
              style: textTheme(context).titleSmall?.copyWith(
                  color: colorScheme(context).onSurface,
                  fontWeight: FontWeight.w500),
            ),
            const SizedBox(
              height: 20,
            ),
            CustomTextFormField(
              obscureText: visibilityProvider.isObscured,
              hint: 'Password',
              autoValidateMode: AutovalidateMode.onUserInteraction,
              validationType: ValidationType.password,
              borderRadius: 12,
              hintColor: colorScheme(context).onSurface.withOpacity(0.8),
              controller: reEnterPassword,
              filled: true,
              fillColor: colorScheme(context).surface,
              borderColor: colorScheme(context).onSurface.withOpacity(.10),
              height: 60,
              focusBorderColor: colorScheme(context).onSurface.withOpacity(.10),
              contentPadding:
                  const EdgeInsets.symmetric(vertical: 20, horizontal: 10),
              prefixIcon: Padding(
                padding: const EdgeInsets.all(15.0),
                child: SvgPicture.asset(
                  AppIcons.lockIcon,
                  height: 19,
                ),
              ),
              suffixIcon: Padding(
                padding: const EdgeInsets.all(15.0),
                child: GestureDetector(
                  onTap: () {
                    visibilityProvider.toggleVisibility();
                  },
                  child: visibilityProvider.isObscured
                      ? Icon(
                          Icons.visibility_off_outlined,
                          color:
                              colorScheme(context).onSurface.withOpacity(0.8),
                        )
                      : Icon(
                          Icons.visibility_outlined,
                          color:
                              colorScheme(context).onSurface.withOpacity(0.8),
                        ),
                ),
              ),
              isDense: true,
            ),
            const SizedBox(height: 100),
            CustomButton(
              iconColor: colorScheme(context).primary,
              arrowCircleColor: colorScheme(context).surface,
              text: 'Change Password',
              backgroundColor: colorScheme(context).primary,
              onPressed: () {
                showDialog(
                    context: context,
                    builder: (BuildContext context) {
                      return Dialog(
                        shape: RoundedRectangleBorder(
                            borderRadius:
                                BorderRadius.circular(20.0)), //this right here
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
                                "Your Account is Ready to Use. You will be\n redirected to the Home Page in a Few\n Seconds.",
                                style: textTheme(context).bodyLarge?.copyWith(
                                    color: colorScheme(context)
                                        .onSurface
                                        .withOpacity(0.8),
                                    fontWeight: FontWeight.w700),
                              ),
                            ],
                          ),
                        ),
                      );
                    });
              },
            ),
          ])),
    );
  }
}
