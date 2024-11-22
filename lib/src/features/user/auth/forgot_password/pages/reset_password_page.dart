import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/app_images.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_app_bar.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_buton.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_textfield.dart';
import 'package:flutter_application_copcup/src/features/user/auth/provider/password_visibility_provider.dart';
import 'package:flutter_application_copcup/src/features/user/auth/sign_up/controller/auth_controller.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:loader_overlay/loader_overlay.dart';
import 'package:provider/provider.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class ResetPasswordPage extends StatefulWidget {
  const ResetPasswordPage({super.key});

  @override
  State<ResetPasswordPage> createState() => _ResetPasswordPageState();
}

class _ResetPasswordPageState extends State<ResetPasswordPage> {
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final signupcontroller = SignUpController();
    Provider.of<PasswordVisibilityProvider>(context, listen: false);
    
    return Scaffold(
      appBar: CustomAppBar(
        title: 'Reset Password',
        onLeadingPressed: () {
          context.pop();
        },
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(25),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Reset your password to regain access to your account.',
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
                    controller: passwordController,
                    filled: true,
                    fillColor: colorScheme(context).surface,
                    borderColor: colorScheme(context).onSurface.withOpacity(.10),
                    height: 60,
                    focusBorderColor: colorScheme(context).onSurface.withOpacity(.10),
                    contentPadding: const EdgeInsets.symmetric(vertical: 20, horizontal: 10),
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
                                color: colorScheme(context).onSurface.withOpacity(0.8),
                              )
                            : Icon(
                                Icons.visibility_outlined,
                                color: colorScheme(context).onSurface.withOpacity(0.8),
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
                    controller: passwordController,
                    filled: true,
                    fillColor: colorScheme(context).surface,
                    borderColor: colorScheme(context).onSurface.withOpacity(.10),
                    height: 60,
                    focusBorderColor: colorScheme(context).onSurface.withOpacity(.10),
                    contentPadding: const EdgeInsets.symmetric(vertical: 20, horizontal: 10),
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
                                color: colorScheme(context).onSurface.withOpacity(0.8),
                              )
                            : Icon(
                                Icons.visibility_outlined,
                                color: colorScheme(context).onSurface.withOpacity(0.8),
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
                'Confirm New Password',
                style: textTheme(context).titleSmall?.copyWith(
                    color: colorScheme(context).onSurface,
                    fontWeight: FontWeight.w500),
              ),
              const SizedBox(
                height: 20,
              ),
              CustomTextFormField(
                obscureText: false,
                hint: 'Confirm New Password',
                autoValidateMode: AutovalidateMode.onUserInteraction,
                validationType: ValidationType.password,
                borderRadius: 12,
                hintColor: colorScheme(context).onSurface.withOpacity(0.8),
                controller: confirmPasswordController,
                filled: true,
                fillColor: colorScheme(context).surface,
                borderColor: colorScheme(context).onSurface.withOpacity(.10),
                height: 60,
                focusBorderColor: colorScheme(context).onSurface.withOpacity(.10),
                contentPadding: const EdgeInsets.symmetric(vertical: 20, horizontal: 10),
                prefixIcon: Padding(
                  padding: const EdgeInsets.all(15.0),
                  child: SvgPicture.asset(
                    AppIcons.lockIcon,
                    height: 19,
                  ),
                ),
              ),
              const SizedBox(height: 100),
              CustomButton(
                iconColor: colorScheme(context).primary,
                arrowCircleColor: colorScheme(context).surface,
                text: 'Reset Password',
                backgroundColor: colorScheme(context).primary,
                onPressed: () {
                  if (_formKey.currentState?.validate() ?? false) {
                    if (passwordController.text != confirmPasswordController.text) {
                   
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Passwords do not match')),
                      );
                    } else {
                      final overlay = context.loaderOverlay;
                      overlay.show();
                      // Proceed with resetting password
                    }
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
