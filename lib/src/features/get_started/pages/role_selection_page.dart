import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/app_images.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_buton.dart';
import 'package:flutter_application_copcup/src/features/get_started/widgets/custom_user_card.dart';
import 'package:flutter_application_copcup/src/routes/go_router.dart';
import 'package:go_router/go_router.dart';

class RoleSelectionPage extends StatelessWidget {
  const RoleSelectionPage({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return SafeArea(
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.all(2),
          child: Column(
            children: [
              SizedBox(
                height: 20,
              ),
              Center(
                child: Image.asset(
                  AppImages.purpleLogo,
                  height: size.height * 0.1,
                  width: size.width * 0.3,
                ),
              ),
              SizedBox(
                height: 20,
              ),
              Text(
                "Let’s Get Started",
                style: textTheme(context).headlineSmall?.copyWith(
                    color: colorScheme(context).onSurface,
                    fontSize: 24,
                    fontWeight: FontWeight.w600),
              ),
              SizedBox(
                height: 20,
              ),
              Center(
                child: Text(
                  "Please Select Your Role!",
                  style: textTheme(context).bodyLarge?.copyWith(
                      color: colorScheme(context).onSurface.withOpacity(0.8),
                      fontWeight: FontWeight.w500),
                ),
              ),
              SizedBox(
                height: 40,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  CustomUserCard(
                    height: size.height * 0.18,
                    width: size.width * 0.35,
                    imagePath: AppImages.userImage,
                    username: "User",
                    defaultBackgroundColor:
                        colorScheme(context).onSurface.withOpacity(0.3),
                    onTapBackgroundColor: colorScheme(context).primary,
                    textColor: colorScheme(context).surface,
                    borderRadius: 12.0,
                  ),
                  CustomUserCard(
                    height: size.height * 0.18,
                    width: size.width * 0.35,
                    imagePath: AppImages.professionalImage,
                    username: "Professional",
                    defaultBackgroundColor:
                        colorScheme(context).onSurface.withOpacity(0.3),
                    onTapBackgroundColor: colorScheme(context).primary,
                    textColor: colorScheme(context).surface,
                    borderRadius: 12.0,
                  ),
                ],
              ),
              SizedBox(
                height: 290,
              ),
              CustomButton(
<<<<<<< HEAD
                arrowCircleColor: colorScheme(context).secondary,
                iconColor: colorScheme(context).secondary,
=======
                iconColor: colorScheme(context).primary,
                arrowCircleColor: colorScheme(context).surface,
>>>>>>> e4f0677bee0e4a6a9a074b2c3b2c4c90ee4659a4
                text: 'Next',
                backgroundColor: colorScheme(context).primary,
                onPressed: () {
                  context.pushNamed(AppRoute.chooseLanguagePage);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
