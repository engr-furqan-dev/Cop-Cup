// ignore_for_file: use_build_context_synchronously
import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/app_images.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_application_copcup/src/routes/go_router.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  // Future<void> navigateBasedOnRole() async {
  //   SharedPreferences prefs = await SharedPreferences.getInstance();
  //   String? userRole = prefs.getString('userRole');

  //   Future.delayed(
  //     const Duration(seconds: 2),
  //     () {
  //       if (userRole == 'User') {
  //         context.pushNamed(AppRoute.userBottomNavBar);
  //       } else if (userRole == 'Seller') {
  //         context.pushNamed(AppRoute.sellerBottomBar);
  //       } else if (userRole == 'Responsible') {
  //         context.pushNamed(AppRoute.responsibleBottomBar);
  //       } else {
  //         context.pushNamed(AppRoute.getStartedPage);
  //       }
  //     },
  //   );
  // }

  @override
  void initState() {
    Future.delayed(
      Duration(seconds: 4),
      () {
        context.pushNamed(AppRoute.getStartedPage);
        // navigateBasedOnRole();
      },
    );
    // if (StaticData.isLoggedIn) {
    //   WidgetsBinding.instance.addPostFrameCallback((_) {
    //     context.pushNamed(AppRoute.responsibleBottomBar);
    //   });
    // } else {
    //   WidgetsBinding.instance.addPostFrameCallback((_) {
    //     context.pushNamed(AppRoute.getStartedPage);
    //   });
    // }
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
