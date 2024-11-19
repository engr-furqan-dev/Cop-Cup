// ignore_for_file: unused_local_variable

import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/app_images.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';

import 'package:flutter_application_copcup/src/common/widgets/custom_app_bar.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_buton.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_textfield.dart';
import 'package:flutter_application_copcup/src/features/user/auth/provider/password_visibility_provider.dart';
import 'package:flutter_application_copcup/src/routes/go_router.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class ChangePasswordPage extends StatelessWidget {
  const ChangePasswordPage({super.key});

  @override
  Widget build(BuildContext context) {
    final visibilityProvider =
        Provider.of<PasswordVisibilityProvider>(context, listen: false);
    final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
    return Scaffold(
      appBar: CustomAppBar(
        title: AppLocalizations.of(context)!.changePasswordTitle,
        onLeadingPressed: () {
          context.pop();
        },
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(25),
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(
              AppLocalizations.of(context)!.oldPasswordLabel,
              style: textTheme(context).titleSmall?.copyWith(
                  color: colorScheme(context).onSurface,
                  fontWeight: FontWeight.w500),
            ),
            const SizedBox(
              height: 20,
            ),
            Consumer<PasswordVisibilityProvider>(
              builder: (context, visibilityProvider, child) {
                return CustomTextFormField(
                  obscureText: visibilityProvider.isOldPasswordObscured,
                  hint: AppLocalizations.of(context)!.oldPasswordLabel,
                  autoValidateMode: AutovalidateMode.onUserInteraction,
                  validationType: ValidationType.password,
                  borderRadius: 12,
                  hintColor: colorScheme(context).onSurface.withOpacity(0.8),
                  controller: visibilityProvider.oldPassword,
                  filled: true,
                  fillColor: colorScheme(context).surface,
                  borderColor: colorScheme(context).onSurface.withOpacity(.10),
                  height: 60,
                  focusBorderColor:
                      colorScheme(context).onSurface.withOpacity(.10),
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
                        visibilityProvider.toggleOldPasswordVisibility();
                      },
                      child: visibilityProvider.isOldPasswordObscured
                          ? Icon(
                              Icons.visibility_off_outlined,
                              color: colorScheme(context)
                                  .onSurface
                                  .withOpacity(0.8),
                            )
                          : Icon(
                              Icons.visibility_outlined,
                              color: colorScheme(context)
                                  .onSurface
                                  .withOpacity(0.8),
                            ),
                    ),
                  ),
                  isDense: true,
                );
              },
            ),
            const SizedBox(
              height: 30,
            ),
            Text(
              AppLocalizations.of(context)!.newPasswordLabel,
              style: textTheme(context).titleSmall?.copyWith(
                  color: colorScheme(context).onSurface,
                  fontWeight: FontWeight.w500),
            ),
            const SizedBox(
              height: 20,
            ),
            Consumer<PasswordVisibilityProvider>(
              builder: (context, visibilityProvider, child) {
                return CustomTextFormField(
                  obscureText: visibilityProvider.isNewPasswordObscured,
                  hint: AppLocalizations.of(context)!.newPasswordLabel,
                  autoValidateMode: AutovalidateMode.onUserInteraction,
                  validationType: ValidationType.password,
                  borderRadius: 12,
                  hintColor: colorScheme(context).onSurface.withOpacity(0.8),
                  controller: visibilityProvider.newPassword,
                  filled: true,
                  fillColor: colorScheme(context).surface,
                  borderColor: colorScheme(context).onSurface.withOpacity(.10),
                  height: 60,
                  focusBorderColor:
                      colorScheme(context).onSurface.withOpacity(.10),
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
                        visibilityProvider.toggleNewPasswordVisibility();
                      },
                      child: visibilityProvider.isNewPasswordObscured
                          ? Icon(
                              Icons.visibility_off_outlined,
                              color: colorScheme(context)
                                  .onSurface
                                  .withOpacity(0.8),
                            )
                          : Icon(
                              Icons.visibility_outlined,
                              color: colorScheme(context)
                                  .onSurface
                                  .withOpacity(0.8),
                            ),
                    ),
                  ),
                  isDense: true,
                );
              },
            ),
            const SizedBox(
              height: 30,
            ),
            Text(
              AppLocalizations.of(context)!.confirmPasswordLabel,
              style: textTheme(context).titleSmall?.copyWith(
                  color: colorScheme(context).onSurface,
                  fontWeight: FontWeight.w500),
            ),
            const SizedBox(
              height: 20,
            ),
            Consumer<PasswordVisibilityProvider>(
              builder: (context, visibilityProvider, child) {
                return CustomTextFormField(
                  obscureText: visibilityProvider.isConfirmPasswordObscured,
                  hint: AppLocalizations.of(context)!.confirmPasswordLabel,
                  autoValidateMode: AutovalidateMode.onUserInteraction,
                  validationType: ValidationType.password,
                  borderRadius: 12,
                  hintColor: colorScheme(context).onSurface.withOpacity(0.8),
                  controller: visibilityProvider.reEnterPassword,
                  filled: true,
                  fillColor: colorScheme(context).surface,
                  borderColor: colorScheme(context).onSurface.withOpacity(.10),
                  height: 60,
                  focusBorderColor:
                      colorScheme(context).onSurface.withOpacity(.10),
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
                        visibilityProvider.toggleConfirmPasswordVisibility();
                      },
                      child: visibilityProvider.isConfirmPasswordObscured
                          ? Icon(
                              Icons.visibility_off_outlined,
                              color: colorScheme(context)
                                  .onSurface
                                  .withOpacity(0.8),
                            )
                          : Icon(
                              Icons.visibility_outlined,
                              color: colorScheme(context)
                                  .onSurface
                                  .withOpacity(0.8),
                            ),
                    ),
                  ),
                  isDense: true,
                );
              },
            ),
            const SizedBox(height: 100),
            CustomButton(
              iconColor: colorScheme(context).primary,
              arrowCircleColor: colorScheme(context).surface,
              text: AppLocalizations.of(context)!.changePasswordButton,
              backgroundColor: colorScheme(context).primary,
              onPressed: () {
                if (_formKey.currentState?.validate() ?? false) {
                  showDialog(
                    context: context,
                    builder: (BuildContext context) {
                      return Dialog(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20.0),
                        ),
                        child: Container(
                          height: 380,
                          width: 320,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Center(
                                child: Lottie.asset(
                                  AppLottieImage.lottieCongrats,
                                  height: 142,
                                  width: 139,
                                ),
                              ),
                              Text(
                                AppLocalizations.of(context)!
                                    .congratulationsText,
                                style: textTheme(context).titleLarge?.copyWith(
                                      color: colorScheme(context)
                                          .onSurface
                                          .withOpacity(0.8),
                                      fontSize: 24,
                                      fontWeight: FontWeight.w600,
                                    ),
                              ),
                              SizedBox(height: 20),
                              Text(
                                AppLocalizations.of(context)!
                                    .accountReadyMessage,
                                style: textTheme(context).bodyMedium?.copyWith(
                                      color: colorScheme(context)
                                          .onSurface
                                          .withOpacity(0.7),
                                      fontWeight: FontWeight.w700,
                                    ),
                              ),
                              Text(
                                AppLocalizations.of(context)!.redirectedText,
                                style: textTheme(context).bodyMedium?.copyWith(
                                      color: colorScheme(context)
                                          .onSurface
                                          .withOpacity(0.7),
                                      fontWeight: FontWeight.w700,
                                    ),
                              ),
                              Text(
                                AppLocalizations.of(context)!.secondsText,
                                style: textTheme(context).bodyMedium?.copyWith(
                                      color: colorScheme(context)
                                          .onSurface
                                          .withOpacity(0.7),
                                      fontWeight: FontWeight.w700,
                                    ),
                              ),
                              SizedBox(height: 20),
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
                    },
                  );

                  Future.delayed(Duration(seconds: 6), () {
                    context.pop(context);
                    context.pushReplacementNamed(AppRoute.signInPage);
                  });
                }
              },
            ),
          ]),
        ),
      ),
    );
  }
}
