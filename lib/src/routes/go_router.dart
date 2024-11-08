import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/features/get_started/pages/choose_language_page.dart';
import 'package:flutter_application_copcup/src/features/get_started/pages/get_started_page.dart';
import 'package:flutter_application_copcup/src/features/get_started/pages/role_selection_page.dart';
import 'package:flutter_application_copcup/src/features/get_started/pages/splash.dart';
import 'package:flutter_application_copcup/src/features/seller/auth/pages/seller_create_passsword_page.dart';
import 'package:flutter_application_copcup/src/features/seller/auth/pages/seller_create_pin_page.dart';
import 'package:flutter_application_copcup/src/features/seller/auth/pages/seller_get_started_page.dart';
import 'package:flutter_application_copcup/src/features/seller/auth/pages/seller_signin_page.dart';
import 'package:flutter_application_copcup/src/features/seller/home/pages/order/pages/seller_order_page.dart';
import 'package:flutter_application_copcup/src/features/seller/home/pages/seller_bottom_bar.dart';
import 'package:flutter_application_copcup/src/features/seller/home/pages/seller_category_page.dart';
import 'package:flutter_application_copcup/src/features/seller/home/pages/seller_home_page.dart';
import 'package:flutter_application_copcup/src/features/seller/home/pages/seller_qr_page.dart';
import 'package:flutter_application_copcup/src/features/seller/home/pages/seller_stock_page.dart';
import 'package:flutter_application_copcup/src/features/seller/setting/pages/seller_setting_page.dart';
import 'package:flutter_application_copcup/src/features/user/auth/pages/forgot_password_page.dart';
import 'package:flutter_application_copcup/src/features/user/auth/pages/otp_verify_with_email_page.dart';
import 'package:flutter_application_copcup/src/features/user/auth/pages/otp_verify_with_phone_page.dart';
import 'package:flutter_application_copcup/src/features/user/auth/pages/sig_in_method_selection_page.dart';
import 'package:flutter_application_copcup/src/features/user/auth/pages/sign_in_page.dart';
import 'package:flutter_application_copcup/src/features/user/auth/pages/sign_up_page.dart';
import 'package:flutter_application_copcup/src/features/user/bottom_nav_bar/user_bottom_nav_bar.dart';
import 'package:flutter_application_copcup/src/features/user/home/pages/all_catagories_page.dart';
import 'package:flutter_application_copcup/src/routes/route_transition.dart';
import 'package:go_router/go_router.dart';

import '../features/responsible/pages/responsible_add_category.dart';
import '../features/responsible/pages/responsible_bottom_bar.dart';
import '../features/responsible/pages/responsible_category_page.dart';
import '../features/responsible/pages/responsible_chat_page.dart';
import '../features/responsible/pages/responsible_create_item.dart';
import '../features/responsible/pages/responsible_home_page.dart';
import '../features/responsible/pages/responsible_manage_category_page.dart';
import '../features/responsible/pages/responsible_stock.dart';
import '../features/responsible/pages/responsible_support_request_page.dart';
import '../features/user/auth/pages/change_password_page.dart';
import 'error_route.dart';

class MyAppRouter {
  static final router = GoRouter(
    initialLocation: '/${AppRoute.responsibleBottomBar}',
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
      ),
      GoRoute(
        name: AppRoute.sigInMethodSelectionPage,
        pageBuilder: (context, state) => buildPageWithFadeTransition(
            context: context, state: state, child: SigInMethodSelectionPage()),
        path: '/${AppRoute.sigInMethodSelectionPage}',
      ),
      GoRoute(
        name: AppRoute.signUpPage,
        pageBuilder: (context, state) => buildPageWithFadeTransition(
            context: context, state: state, child: SignUpPage()),
        path: '/${AppRoute.signUpPage}',
      ),
      GoRoute(
        name: AppRoute.forgotPasswordPage,
        pageBuilder: (context, state) => buildPageWithFadeTransition(
            context: context, state: state, child: ForgotPasswordPage()),
        path: '/${AppRoute.forgotPasswordPage}',
      ),
      GoRoute(
        name: AppRoute.otpVerificationEmailPage,
        pageBuilder: (context, state) => buildPageWithFadeTransition(
            context: context, state: state, child: OtpVerifyWithEmailPage()),
        path: '/${AppRoute.otpVerificationEmailPage}',
      ),
      GoRoute(
        name: AppRoute.otpVerificationPhoneNoPage,
        pageBuilder: (context, state) => buildPageWithFadeTransition(
            context: context, state: state, child: OtpVerifyWithPhonePage()),
        path: '/${AppRoute.otpVerificationPhoneNoPage}',
      ),
      GoRoute(
        name: AppRoute.changePasswordPage,
        pageBuilder: (context, state) => buildPageWithFadeTransition(
            context: context, state: state, child: ChangePasswordPage()),
        path: '/${AppRoute.changePasswordPage}',
      ),
      GoRoute(
        name: AppRoute.allCatagoriesPage,
        pageBuilder: (context, state) => buildPageWithFadeTransition(
            context: context, state: state, child: AllCategoriesPage()),
        path: '/${AppRoute.allCatagoriesPage}',
      ),
      GoRoute(
        name: AppRoute.userBottomNavBar,
        pageBuilder: (context, state) => buildPageWithFadeTransition(
            context: context, state: state, child: UserBottomNavBar()),
        path: '/${AppRoute.userBottomNavBar}',
      ),
      GoRoute(
        name: AppRoute.sellerGetStarted,
        pageBuilder: (context, state) => buildPageWithFadeTransition(
            context: context, state: state, child: SellerGetStartedPage()),
        path: '/${AppRoute.sellerGetStarted}',
      ),
      GoRoute(
        name: AppRoute.sellerSignIn,
        pageBuilder: (context, state) => buildPageWithFadeTransition(
            context: context, state: state, child: SellerSigninPage()),
        path: '/${AppRoute.sellerSignIn}',
      ),
      GoRoute(
        name: AppRoute.sellerCreatePin,
        pageBuilder: (context, state) => buildPageWithFadeTransition(
            context: context, state: state, child: SellerCreatePinPage()),
        path: '/${AppRoute.sellerCreatePin}',
      ),
      GoRoute(
        name: AppRoute.sellerCreatePassword,
        pageBuilder: (context, state) => buildPageWithFadeTransition(
            context: context, state: state, child: SellerCreatePasswordPage()),
        path: '/${AppRoute.sellerCreatePassword}',
      ),
      GoRoute(
        name: AppRoute.sellerHomePage,
        pageBuilder: (context, state) => buildPageWithFadeTransition(
            context: context, state: state, child: SellerHomePage()),
        path: '/${AppRoute.sellerHomePage}',
      ),
      GoRoute(
        name: AppRoute.sellerQrPage,
        pageBuilder: (context, state) => buildPageWithFadeTransition(
            context: context, state: state, child: SellerQrPage()),
        path: '/${AppRoute.sellerQrPage}',
      ),
      GoRoute(
        name: AppRoute.sellerStockPage,
        pageBuilder: (context, state) => buildPageWithFadeTransition(
            context: context, state: state, child: SellerStockPage()),
        path: '/${AppRoute.sellerStockPage}',
      ),
      GoRoute(
        name: AppRoute.sellerCategoryPage,
        pageBuilder: (context, state) => buildPageWithFadeTransition(
            context: context, state: state, child: SellerCategoryPage()),
        path: '/${AppRoute.sellerCategoryPage}',
      ),
      GoRoute(
        name: AppRoute.sellerOrderPage,
        pageBuilder: (context, state) => buildPageWithFadeTransition(
            context: context, state: state, child: SellerOrderPage()),
        path: '/${AppRoute.sellerOrderPage}',
      ),
      GoRoute(
        name: AppRoute.sellerBottomBar,
        pageBuilder: (context, state) => buildPageWithFadeTransition(
            context: context, state: state, child: SellerBottomBar()),
        path: '/${AppRoute.sellerBottomBar}',
      ),
      GoRoute(
        name: AppRoute.sellerSettingPage,
        pageBuilder: (context, state) => buildPageWithFadeTransition(
            context: context, state: state, child: SellerSettingPage()),
        path: '/${AppRoute.sellerSettingPage}',
      ),
      GoRoute(
        name: AppRoute.responsibleHomePage,
        pageBuilder: (context, state) => buildPageWithFadeTransition(
            context: context, state: state, child: ResponsibleHomePage()),
        path: '/${AppRoute.responsibleHomePage}',
      ),
      GoRoute(
        name: AppRoute.responsibleStock,
        pageBuilder: (context, state) => buildPageWithFadeTransition(
            context: context, state: state, child: ResponsibleStock()),
        path: '/${AppRoute.responsibleStock}',
      ),
      GoRoute(
        name: AppRoute.responsibleBottomBar,
        pageBuilder: (context, state) => buildPageWithFadeTransition(
            context: context, state: state, child: ResponsibleBottomBar()),
        path: '/${AppRoute.responsibleBottomBar}',
      ),
      GoRoute(
        name: AppRoute.responsibleCategoryPage,
        pageBuilder: (context, state) => buildPageWithFadeTransition(
            context: context, state: state, child: ResponsibleCategoryPage()),
        path: '/${AppRoute.responsibleCategoryPage}',
      ),
      GoRoute(
        name: AppRoute.responsibleManageCategoryPage,
        pageBuilder: (context, state) => buildPageWithFadeTransition(
            context: context,
            state: state,
            child: ResponsibleManageCategoryPage()),
        path: '/${AppRoute.responsibleManageCategoryPage}',
      ),
      GoRoute(
        name: AppRoute.responsibleCreateItemPage,
        pageBuilder: (context, state) => buildPageWithFadeTransition(
            context: context, state: state, child: ResponsibleCreateItemPage()),
        path: '/${AppRoute.responsibleCreateItemPage}',
      ),
      GoRoute(
        name: AppRoute.responsibleAddCategoryPage,
        pageBuilder: (context, state) => buildPageWithFadeTransition(
            context: context,
            state: state,
            child: ResponsibleAddCategoryPage()),
        path: '/${AppRoute.responsibleAddCategoryPage}',
      ),
      GoRoute(
        name: AppRoute.responsibleSupportRequestPage,
        pageBuilder: (context, state) => buildPageWithFadeTransition(
          context: context,
          state: state,
          child: ResponsibleSupportRequestPage(),
        ),
        path: '/${AppRoute.responsibleSupportRequestPage}',
      ),
      GoRoute(
        name: AppRoute.responsibleChatPage,
        pageBuilder: (context, state) => buildPageWithFadeTransition(
          context: context,
          state: state,
          child: ResponsibleChatPage(),
        ),
        path: '/${AppRoute.responsibleChatPage}',
      ),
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
  static const String splashScreen = 'splash-screen';

  // get Started Page
  static const String getStartedPage = 'getStartedPage';
  static const String roleSelectionPage = 'roleSelectionPage';
  static const String chooseLanguagePage = 'chooseLanguagePage';

//User Section
  // auth section
  static const String sigInMethodSelectionPage = 'sigInMethodSelectionPage';
  static const String signInPage = 'signin-page';
  static const String signUpPage = 'signUpPage';
  static const String forgotPasswordPage = 'forgotPasswordPage';
  static const String otpVerificationPhoneNoPage = 'otpVerificationPhoneNoPage';
  static const String otpVerificationEmailPage = 'otpVerificationEmailPage';
  static const String changePasswordPage = 'changePasswordPage';

  /// bottom Nav bar
  static const String userBottomNavBar = 'userBottomNavBar';

  ///
  static const String allCatagoriesPage = 'allCatagoriesPage';

  //_______________________Seller routes
  static const String sellerGetStarted = 'sellerGetStarted';
  static const String sellerSignIn = 'sellerSignIn';
  static const String sellerCreatePin = 'sellerCreatePin';
  static const String sellerCreatePassword = 'sellerCreatePassword';
  static const String sellerHomePage = 'sellerHomePage';

  // search pages
  static const String searchEventsPage = 'searchEventsPage';

  // profile
  static const String notificationsPage = 'notificationsPage';
  static const String termsConditionPage = 'termsConditionPage';
  static const String contactUsPage = 'contactUsPage';
  static const String editProfilePage = 'editProfilePage';

  static const String sellerQrPage = 'sellerQrPage';
  static const String sellerStockPage = 'sellerStockPage';
  static const String sellerCategoryPage = 'sellerCategoryPage';
  static const String sellerOrderPage = 'sellerOrderPage';
  static const String sellerBottomBar = 'sellerBottomBar';
  static const String sellerSettingPage = 'sellerSettingPage';

  //Responsible
  static const String responsibleHomePage = 'responsible-home-page';
  static const String responsibleStock = 'responsible-stock';
  static const String responsibleBottomBar = 'responsible-bottom-bar';
  static const String responsibleCategoryPage = 'responsible-category_page';
  static const String responsibleManageCategoryPage =
      'responsible-manage-category-page';
  static const String responsibleCreateItemPage =
      'responsible-create-item-page';
  static const String responsibleAddCategoryPage =
      'responsible-add-category_page';
  static const String responsibleSupportRequestPage =
      'responsible-support-request-page';
  static const String responsibleChatPage = 'responsible-chat_page';
}
