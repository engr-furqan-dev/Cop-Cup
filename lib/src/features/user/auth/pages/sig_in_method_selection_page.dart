import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/app_images.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_buton.dart';
import 'package:flutter_application_copcup/src/routes/go_router.dart';
import 'package:go_router/go_router.dart';

import '../widgets/custom_sigi_in_button.dart';

class SigInMethodSelectionPage extends StatelessWidget {
  const SigInMethodSelectionPage({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 15),
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(
                height: 40,
              ),
              Center(
                child: Text(
                  "Let’s Get Started",
                  style: textTheme(context).headlineSmall?.copyWith(
                      color: colorScheme(context).onSurface,
                      fontSize: 24,
                      fontWeight: FontWeight.w600),
                ),
              ),
              const SizedBox(
                height: 20,
              ),
              Center(
                child: Text(
                  "Let’s dive into your account!",
                  style: textTheme(context).bodyLarge?.copyWith(
                      color: colorScheme(context).onSurface.withOpacity(0.8),
                      fontWeight: FontWeight.w500),
                ),
              ),
              const SizedBox(
                height: 10,
              ),
              Center(
                child: Image.asset(
                  AppImages.vectorImage,
                  height: size.height * 0.4,
                  width: size.width * 0.6,
                ),
              ),
              const SizedBox(
                height: 10,
              ),
              CustomSigInButton(
                svgIconPath: AppIcons.googleIcon,
                text: 'Continue with Google',
                onPressed: () {},
              ),
              const SizedBox(
                height: 20,
              ),
              CustomSigInButton(
                svgIconPath: AppIcons.appleIcon,
                text: 'Continue with Apple',
                onPressed: () {},
              ),
              const SizedBox(
                height: 10,
              ),
              CustomButton(
                iconColor: colorScheme(context).primary,
                arrowCircleColor: colorScheme(context).surface,
                text: 'Sign up',
                backgroundColor: colorScheme(context).primary,
                onPressed: () {
                  context.pushNamed(AppRoute.signUpPage);
                },
              ),
              SizedBox(
                height: 10,
              ),
              SizedBox(
                width: double.infinity,
                height: size.height * 0.08,
                child: ElevatedButton(
                  onPressed: () {
                    context.pushNamed(AppRoute.signInPage);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: colorScheme(context).surface,
                    shape: RoundedRectangleBorder(
                      side: BorderSide(color: colorScheme(context).primary),
                      borderRadius: BorderRadius.circular(30.0),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const SizedBox(
                        width: 40,
                      ),
                      Text('Login',
                          style: textTheme(context).titleMedium?.copyWith(
                              color: colorScheme(context).primary,
                              fontWeight: FontWeight.w600)),
                      CircleAvatar(
                        radius: 22,
                        backgroundColor: colorScheme(context).primary,
                        child: Icon(
                          Icons.arrow_forward,
                          color: colorScheme(context).surface,
                          size: 24.0,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(
                height: 20,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
