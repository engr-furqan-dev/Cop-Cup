import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_buton.dart';
import 'package:flutter_application_copcup/src/routes/go_router.dart';
import 'package:go_router/go_router.dart';

import '../../../common/constants/app_images.dart';

class GetStartedPage extends StatelessWidget {
  const GetStartedPage({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
        body: Column(children: [
      Container(
        height: size.height * 0.97,
        width: size.width,
        decoration: BoxDecoration(
          image: DecorationImage(
              image: AssetImage(AppImages.getStartedImage), fit: BoxFit.cover),
        ),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 335),
              child: Container(
                height: size.height * 0.55,
                width: size.width,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.transparent,
                      colorScheme(context).surface,
                    ],
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      "Discover Existing\nEvents Near You",
                      style: textTheme(context).headlineLarge?.copyWith(
                        color: colorScheme(context).onSurface,
                        fontWeight: FontWeight.w700,
                        shadows: [
                          Shadow(
                            blurRadius: 10.0,
                            color: Colors.black.withOpacity(0.5),
                            offset: const Offset(2, 2),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                      height: 20,
                    ),
                    Center(
                      child: Text(
                        "From food festivals to live music, explore\n a variety of events happening around\n you. Tailor your experience by selecting\n your favorite event categories.",
                        style: textTheme(context).bodyLarge?.copyWith(
                          color: colorScheme(context).onSurface,
                          fontWeight: FontWeight.w500,
                          shadows: [
                            Shadow(
                              blurRadius: 10.0,
                              color: Colors.black.withOpacity(0.5),
                              offset: const Offset(1, 1),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 50,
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
                        context.pushNamed(AppRoute.roleSelectionPage);
                      },
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      )
    ]));
  }
}
