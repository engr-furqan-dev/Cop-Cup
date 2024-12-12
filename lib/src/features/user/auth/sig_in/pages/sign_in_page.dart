// ignore_for_file: override_on_non_overriding_member, unused_local_variable

import 'dart:developer';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_application_copcup/src/common/constants/app_colors.dart';
import 'package:flutter_application_copcup/src/common/constants/app_images.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';

import 'package:flutter_application_copcup/src/common/utils/custom_snack_bar.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_buton.dart';
import 'package:flutter_application_copcup/src/features/user/auth/provider/password_visibility_provider.dart';
import 'package:flutter_application_copcup/src/features/user/auth/controller/auth_controller.dart';
import 'package:flutter_application_copcup/src/features/user/auth/widgets/custom_sigi_in_button.dart';
import 'package:flutter_application_copcup/src/features/user/profile/provider/user_data_provider.dart';
import 'package:flutter_application_copcup/src/routes/go_router.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:loader_overlay/loader_overlay.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../../common/widgets/custom_textfield.dart';

class SignInPage extends StatefulWidget {
  final String role;

  const SignInPage({
    required this.role,
    super.key,
  });

  @override
  State<SignInPage> createState() => _SignInPageState();
}

class _SignInPageState extends State<SignInPage> {
  final email = TextEditingController();
  static Future<User?> signInWithGoogle({required BuildContext context}) async {
    FirebaseAuth auth = FirebaseAuth.instance;
    User? user;

    final GoogleSignIn googleSignIn = GoogleSignIn();

    final GoogleSignInAccount? googleSignInAccount =
        await googleSignIn.signIn();

    if (googleSignInAccount != null) {
      final GoogleSignInAuthentication googleSignInAuthentication =
          await googleSignInAccount.authentication;

      final AuthCredential credential = GoogleAuthProvider.credential(
        accessToken: googleSignInAuthentication.accessToken,
        idToken: googleSignInAuthentication.idToken,
      );

      try {
        final UserCredential userCredential =
            await auth.signInWithCredential(credential);

        user = userCredential.user;
      } on FirebaseAuthException catch (e) {
        if (e.code == 'account-exists-with-different-credential') {
          // handle the error here
        } else if (e.code == 'invalid-credential') {
          // handle the error here
        }
      } catch (e) {
        // handle the error here
      }
    }

    return user;
  }

  final password = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final authcontroller = AuthController();
  Future<void> saveLoginState() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    print('Saving login state...');
    await prefs.setString('userRole', "User");
    await prefs.setBool('isLoggedIn', true);
    print('Login state saved!');
    context.pushReplacementNamed(AppRoute.userBottomNavBar);
  }

  @override
  Widget build(BuildContext context) {
    final visibilityProvider = Provider.of<PasswordVisibilityProvider>(context);
    final checkboxProvider = Provider.of<CheckboxProvider>(context);

    return Scaffold(
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 10, vertical: 35),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Let’s Sign In.!',
                style: textTheme(context).headlineSmall?.copyWith(
                    color: colorScheme(context).onSurface,
                    fontSize: 24,
                    fontWeight: FontWeight.w600),
              ),
              const SizedBox(
                height: 20,
              ),
              Text(
                'Fill the information to login account!',
                style: textTheme(context).bodyLarge?.copyWith(
                    color: colorScheme(context).onSurface.withOpacity(0.8),
                    fontWeight: FontWeight.w700),
              ),
              SizedBox(
                height: 30,
              ),
              CustomTextFormField(
                hint: 'Email',
                autoValidateMode: AutovalidateMode.onUserInteraction,
                validationType: ValidationType.email,
                borderRadius: 12,
                hintColor: colorScheme(context).onSurface.withOpacity(0.8),
                controller: email,
                filled: true,
                fillColor: colorScheme(context).surface,
                borderColor: colorScheme(context).onSurface.withOpacity(0.10),
                height: 70,
                focusBorderColor:
                    colorScheme(context).onSurface.withOpacity(0.10),
                contentPadding:
                    EdgeInsets.symmetric(vertical: 20, horizontal: 10),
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
              Consumer<PasswordVisibilityProvider>(
                builder: (context, visibilityProvider, child) {
                  return CustomTextFormField(
                    obscureText: visibilityProvider.isPasswordObscured,
                    hint: 'Password',
                    autoValidateMode: AutovalidateMode.onUserInteraction,
                    validationType: ValidationType.password,
                    borderRadius: 12,
                    hintColor: colorScheme(context).onSurface.withOpacity(0.8),
                    controller: password,
                    filled: true,
                    fillColor: colorScheme(context).surface,
                    borderColor:
                        colorScheme(context).onSurface.withOpacity(.10),
                    height: 60,
                    focusBorderColor:
                        colorScheme(context).onSurface.withOpacity(.10),
                    contentPadding: const EdgeInsets.symmetric(
                        vertical: 20, horizontal: 10),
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
                          visibilityProvider.togglePasswordVisibility();
                        },
                        child: visibilityProvider.isPasswordObscured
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
              SizedBox(
                height: 30,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  GestureDetector(
                    onTap: () {
                      checkboxProvider.toggleChecked();
                    },
                    child: Container(
                      height: 19,
                      width: 19,
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: AppColor.appGreenColor,
                          width: 1.5,
                        ),
                        borderRadius: BorderRadius.circular(4),
                        color: checkboxProvider.isChecked
                            ? AppColor.appGreenColor
                            : Colors.transparent,
                      ),
                      child: checkboxProvider.isChecked
                          ? const Icon(
                              Icons.check,
                              size: 15,
                              color: Colors.white,
                            )
                          : null,
                    ),
                  ),
                  SizedBox(
                    width: 10,
                  ),
                  Text(
                    'Remember Me',
                    style: textTheme(context)
                        .bodyLarge
                        ?.copyWith(color: AppColor.appGreyColor),
                  ),
                  SizedBox(
                    width: 50,
                  ),
                  TextButton(
                    onPressed: () {
                      context.pushNamed(
                        AppRoute.forgotPasswordPage,
                        extra: {
                          'email': email.text,
                          'role': widget.role,
                        },
                      );
                    },
                    child: Text(
                      'Forgot Password?',
                      style: textTheme(context)
                          .bodyLarge
                          ?.copyWith(color: AppColor.appGreyColor),
                    ),
                  )
                ],
              ),
              const SizedBox(
                height: 20,
              ),
              CustomButton(
                iconColor: colorScheme(context).primary,
                arrowCircleColor: colorScheme(context).surface,
                text: 'Sign In',
                backgroundColor: colorScheme(context).primary,
                onPressed: () async {
                  final overlay = context.loaderOverlay;

                  if (_formKey.currentState!.validate()) {
                    authcontroller.rememberMe
                        ? TextInput.finishAutofillContext()
                        : null;
                    final overlay = context.loaderOverlay;

                    overlay.show();
                    authcontroller.loginUser(
                      email: email.text,
                      password: password.text,
                      onSuccess: (message) async {
                        overlay.hide();
                        showSnackbar(message: 'Sucess$message');
                        Provider.of<UserDataProvider>(context, listen: false)
                            .getUsersData();
                        await saveLoginState();
                        String? fcmToken =
                            await FirebaseMessaging.instance.getToken();
                        log('FcmToken${fcmToken}');
                      },
                      onError: (error) {
                        showSnackbar(message: error, isError: true);
                      },
                    );
                  }
                },
              ),
              const SizedBox(
                height: 20,
              ),
              Center(
                child: Text(
                  'Or Continue With',
                  style: textTheme(context).bodyLarge?.copyWith(
                      color: colorScheme(context).onSurface.withOpacity(0.7),
                      fontWeight: FontWeight.w800),
                ),
              ),
              const SizedBox(
                height: 50,
              ),
              CustomSigInButton(
                svgIconPath: AppIcons.googleIcon,
                text: 'Continue with Google',
                onPressed: () {
                  signInWithGoogle(context: context);
                },
              ),
              const SizedBox(
                height: 20,
              ),
              CustomSigInButton(
                svgIconPath: AppIcons.appleIcon,
                text: 'Continue with Apple',
                onPressed: () {},
              ),
            ],
          ),
        ),
      ),
    );
  }
}
