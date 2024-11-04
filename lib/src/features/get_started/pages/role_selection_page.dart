import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/app_images.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_buton.dart';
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
          padding: const EdgeInsets.all(19),
          child: Column(
            children: [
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
                  Container(
                    height: size.height * 0.18,
                    width: size.width * 0.35,
                    decoration: BoxDecoration(
                        color: colorScheme(context).primary,
                        borderRadius: BorderRadius.circular(12)),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Image.asset(
                          AppImages.userImage,
                          height: size.height * 0.08,
                          width: size.width * 0.3,
                        ),
                        Text(
                          "User",
                          style: textTheme(context).bodyLarge?.copyWith(
                              color: colorScheme(context).surface,
                              fontWeight: FontWeight.w500),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    height: size.height * 0.18,
                    width: size.width * 0.35,
                    decoration: BoxDecoration(
                      color: colorScheme(context).onSurface.withOpacity(0.3),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Image.asset(
                          AppImages.professionalImage,
                          height: size.height * 0.08,
                          width: size.width * 0.3,
                        ),
                        Text(
                          "Professional",
                          style: textTheme(context).bodyLarge?.copyWith(
                              color: colorScheme(context).surface,
                              fontWeight: FontWeight.w500),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 90,
                  ),
                  CustomButton(
                    text: 'Next',
                    backgroundColor: colorScheme(context).primary,
                    onPressed: () {
                      // context.pushNamed(AppRoute.roleSelectionPage);
                    },
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
