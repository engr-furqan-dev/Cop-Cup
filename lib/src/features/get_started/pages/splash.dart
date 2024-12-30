// ignore_for_file: use_build_context_synchronously
import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/app_images.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_application_copcup/src/common/constants/static_data.dart';
import 'package:flutter_application_copcup/src/routes/go_router.dart';
import 'package:go_router/go_router.dart';
import 'package:loader_overlay/loader_overlay.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  Future<void> _navigateToNextScreen() async {
    Future.delayed(const Duration(milliseconds: 2500), () {
      if (StaticData.isFirstTime) {
        context.pushReplacementNamed(AppRoute.sigInMethodSelectionPage);
      } else if (StaticData.isLoggedIn) {
        if (StaticData.isUser) {
          context.pushReplacementNamed(AppRoute.userBottomNavBar);
        }
        if (StaticData.isSeller) {
          context.pushReplacementNamed(AppRoute.sellerBottomBar);
        }
        if (!StaticData.isSeller && !StaticData.isUser) {
          context.pushReplacementNamed(AppRoute.responsibleBottomBar);
        }
      } else {
        context.pushReplacementNamed(AppRoute.sigInMethodSelectionPage);
      }
      context.loaderOverlay.hide();
    });
  }

  @override
  void initState() {
    Future.delayed(
      Duration(seconds: 4),
      () {
        context.pushNamed(AppRoute.sigInMethodSelectionPage);
        // _navigateToNextScreen();
      },
    );

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: colorScheme(context).primary,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Center(
            child: Image.asset(
              AppImages.appLogoImageLargen,
              height: size.height * 0.4,
              width: size.width * 0.6,
            ),
          ),
        ],
      ),
    );
  }
}
