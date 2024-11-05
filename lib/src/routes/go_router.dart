import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/features/get_started/pages/choose_language_page.dart';
import 'package:flutter_application_copcup/src/features/get_started/pages/get_started_page.dart';
import 'package:flutter_application_copcup/src/features/get_started/pages/role_selection_page.dart';
import 'package:flutter_application_copcup/src/features/get_started/pages/splash.dart';
import 'package:flutter_application_copcup/src/features/user/auth/pages/signin_.dart';
import 'package:flutter_application_copcup/src/routes/route_transition.dart';
import 'package:go_router/go_router.dart';
import 'error_route.dart';

class MyAppRouter {
  static final router = GoRouter(
    initialLocation: '/${AppRoute.signInPage}',
    routes: [
      GoRoute(
        name: AppRoute.splashScreen,
        path: '/${AppRoute.splashScreen}',
        pageBuilder: (context, state) => buildPageWithFadeTransition<void>(
          context: context,
          state: state,
          child: const SplashScreen(),
        ),
      ),
      GoRoute(
        name: AppRoute.signInPage,
        pageBuilder: (context, state) => buildPageWithFadeTransition(
            context: context, state: state, child: const SignInPage()),
        path: '/${AppRoute.signInPage}',
      ),
      GoRoute(
        name: AppRoute.getStartedPage,
        pageBuilder: (context, state) => buildPageWithFadeTransition(
            context: context, state: state, child: const GetStartedPage()),
        path: '/${AppRoute.getStartedPage}',
      ),
      GoRoute(
        name: AppRoute.roleSelectionPage,
        pageBuilder: (context, state) => buildPageWithFadeTransition(
            context: context, state: state, child: const RoleSelectionPage()),
        path: '/${AppRoute.roleSelectionPage}',
      ),
      GoRoute(
        name: AppRoute.chooseLanguagePage,
        pageBuilder: (context, state) => buildPageWithFadeTransition(
            context: context, state: state, child: ChooseLanguagePage()),
        path: '/${AppRoute.chooseLanguagePage}',
      )
    ],
    errorPageBuilder: (context, state) {
      return const MaterialPage(child: ErrorPage());
    },
  );

  static void clearAndNavigate(BuildContext context, String name) {
    while (context.canPop()) {
      context.pop();
    }
    context.pushReplacementNamed(name);
  }
}

class AppRoute {
  static const String errorPage = 'error-page';
  static const splashScreen = 'splash-screen';
  static const signInPage = 'signin-page';
  // get Started Page
  static const String getStartedPage = 'getStartedPage';
  static const String roleSelectionPage = 'roleSelectionPage';
  static const String chooseLanguagePage = 'chooseLanguagePage';
}
