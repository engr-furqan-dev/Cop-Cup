import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_application_copcup/src/common/utils/shared_preference_helper.dart';
import 'package:flutter_application_copcup/src/core/notification_services.dart';
import 'package:flutter_application_copcup/src/features/app_localiztion/provider/app_language_provider.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/category_management/controller/category_management_controller.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/create_category/controller/create_category_controller.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/create_event_page/controller/create_event_controller.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/event_category/controller/event_category_controller.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/event_management/controller/event_management_provider.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/settings/promo_codes/controller/promo_code_controller.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/user_management/provider/manage_user_provider.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/auth/provider/admin_auth_provider.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/admin_dashboard/provider/admin_dashboard_controller.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/user_management/controller/user_manage_controller.dart';
import 'package:flutter_application_copcup/src/features/responsible/add_event_catagory/controller/event_category_controller.dart';
import 'package:flutter_application_copcup/src/features/responsible/add_event/controller/event_controller.dart';
import 'package:flutter_application_copcup/src/features/get_started/provider/color_provider.dart';
import 'package:flutter_application_copcup/src/features/get_started/provider/language_provider.dart';
import 'package:flutter_application_copcup/src/features/responsible/add_food_catagory/controller/add_food_catagory_controller.dart';
import 'package:flutter_application_copcup/src/features/responsible/add_food_item/controller/food_item_controller.dart';
import 'package:flutter_application_copcup/src/features/responsible/add_food_catagory/provider/food_catagory_provider.dart';
import 'package:flutter_application_copcup/src/features/responsible/add_seller/seller_auth_controller/seller_auth_controller.dart';
import 'package:flutter_application_copcup/src/features/responsible/responsible_auth/responsible_auth_controller/responsible_auth_controller.dart';
import 'package:flutter_application_copcup/src/features/responsible/responsible_home/provider/refund_provider.dart';
import 'package:flutter_application_copcup/src/features/responsible/responsible_payment_methid/provider/payment_provider.dart';
import 'package:flutter_application_copcup/src/features/responsible/responsible_order/provider/responsible_order_provider.dart';
import 'package:flutter_application_copcup/src/features/responsible/responsible_bottom_nav_bar/provider/responsible_bottom_bar.dart';
import 'package:flutter_application_copcup/src/features/responsible/responsible_transfer_money/resposible_transfer_provider/reposible_transfer_provider.dart';
import 'package:flutter_application_copcup/src/features/responsible/responsible_transfer_money/widget/bank_select_provider.dart';
import 'package:flutter_application_copcup/src/features/responsible/responsible_transfer_money/widget/sim_selction_provider.dart';
import 'package:flutter_application_copcup/src/features/responsible/seller_bank_account/controller/seller_bank_controller.dart';
import 'package:flutter_application_copcup/src/features/seller/auth/seller_provider.dart';
import 'package:flutter_application_copcup/src/features/seller/contact_us/controller/contact_us_controller.dart';
import 'package:flutter_application_copcup/src/features/seller/coupons/controller/coupon_controller.dart';
import 'package:flutter_application_copcup/src/features/responsible/delivery_charges/controller/delivery_charges_controller.dart';
import 'package:flutter_application_copcup/src/features/seller/home/provider/seller_home_provider.dart';
import 'package:flutter_application_copcup/src/features/seller/seller_order/provider/seller_order_provider.dart';
import 'package:flutter_application_copcup/src/features/seller/setting/provider/seller_setting_provider.dart';
import 'package:flutter_application_copcup/src/features/user/auth/provider/country_picker_provider.dart';
import 'package:flutter_application_copcup/src/features/user/auth/provider/forgot_password_provider.dart';
import 'package:flutter_application_copcup/src/features/user/auth/provider/password_visibility_provider.dart';
import 'package:flutter_application_copcup/src/features/user/auth/controller/auth_controller.dart';
import 'package:flutter_application_copcup/src/features/user/bottom_nav_bar/provider/bottom_nav_bar_provider.dart';
import 'package:flutter_application_copcup/src/features/user/calender/provider/cart_provider.dart';
import 'package:flutter_application_copcup/src/features/user/calender/provider/radio_provider.dart';
import 'package:flutter_application_copcup/src/features/user/cart/controller/cart_controller.dart';
import 'package:flutter_application_copcup/src/features/user/chat/controller/chat_controller.dart';
import 'package:flutter_application_copcup/src/features/user/home/controller/favourite_controller.dart';
import 'package:flutter_application_copcup/src/features/user/home/controller/location_controller.dart';
import 'package:flutter_application_copcup/src/features/user/home/provider/catagory_provider.dart';
import 'package:flutter_application_copcup/src/features/user/home/provider/favourite_provider.dart';
import 'package:flutter_application_copcup/src/features/user/profile/provider/user_data_provider.dart';
import 'package:flutter_application_copcup/src/features/user/payment/controller/payment_controller.dart';
import 'package:flutter_application_copcup/src/features/user/search_events/controller/search_event_controller.dart';
import 'package:flutter_application_copcup/src/features/user/transaction/controller/transcation_controller.dart';

import 'package:flutter_application_copcup/src/routes/go_router.dart';
import 'package:flutter_application_copcup/src/theme/app_theme.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:loader_overlay/loader_overlay.dart';
import 'package:provider/provider.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SharedPrefHelper.getInitialValue();

  // await Firebase.initializeApp(
  //   options: DefaultFirebaseOptions.currentPlatform,
  // );
  SystemChrome.setPreferredOrientations(
      [DeviceOrientation.portraitUp, DeviceOrientation.portraitDown]);
  // final NotificationService notificationService = NotificationService();
  // await notificationService.initialize();
  // await notificationService.requestPermission();
  // await notificationService.enableAutoInit();
  // FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

  runApp(MultiProvider(providers: [
    ChangeNotifierProvider(create: (_) => RoleProvider()),
    ChangeNotifierProvider(create: (_) => LanguageProvider()),
    ChangeNotifierProvider(create: (_) => SellerAuthProvider()),
    ChangeNotifierProvider(create: (_) => PasswordVisibilityProvider()),
    ChangeNotifierProvider(create: (_) => AuthController()),
    ChangeNotifierProvider(create: (_) => AdminAuthController()),
    ChangeNotifierProvider(create: (_) => ManageUserController()),
    ChangeNotifierProvider(create: (_) => FoodCategoryProvider()),
    ChangeNotifierProvider(create: (_) => CheckboxProvider()),
    ChangeNotifierProvider(create: (_) => CountryPickerProvider()),
    ChangeNotifierProvider(create: (_) => NavigationProvider()),
    ChangeNotifierProvider(create: (_) => CategoryProvider()),
    ChangeNotifierProvider(create: (_) => SellerHomeProvider()),
    ChangeNotifierProvider(create: (_) => FavoritesProvider()),
    ChangeNotifierProvider(create: (_) => SellerOrderProvider()),
    ChangeNotifierProvider(create: (_) => AdminDashboardController()),
    ChangeNotifierProvider(create: (_) => ManageUserController()),
    ChangeNotifierProvider(create: (_) => ResponsibleTransferProvider()),
    ChangeNotifierProvider(create: (_) => PaymentMethodProvider()),
    ChangeNotifierProvider(create: (_) => SellerSettingProvider()),
    ChangeNotifierProvider(create: (_) => PaymentProvider()),
    ChangeNotifierProvider(create: (_) => SellerOrderProvider()),
    ChangeNotifierProvider(create: (_) => ResponsibleOrderProvider()),
    ChangeNotifierProvider(create: (_) => FavoritesProvider()),
    ChangeNotifierProvider(create: (_) => ResponsibleHomeProvider()),
    ChangeNotifierProvider(create: (_) => RefundProvider()),
    ChangeNotifierProvider(create: (_) => BankSelectionProvider()),
    ChangeNotifierProvider(create: (_) => SimSelectionProvider()),
    ChangeNotifierProvider(create: (_) => AppLanguageNotifier()),
    ChangeNotifierProvider(create: (_) => ForgotPasswordProvider()),
    ChangeNotifierProvider(create: (_) => CartProvider()),
    ChangeNotifierProvider(create: (_) => EventCategoryController()),
    ChangeNotifierProvider(create: (_) => EventController()),
    ChangeNotifierProvider(create: (_) => FoodCatagoryController()),
    ChangeNotifierProvider(create: (_) => FoodItemController()),
    ChangeNotifierProvider(create: (_) => ContactUsController()),
    ChangeNotifierProvider(create: (_) => ResponsibleAuthController()),
    ChangeNotifierProvider(create: (_) => CartController()),
    ChangeNotifierProvider(create: (_) => UserDataProvider()),
    ChangeNotifierProvider(create: (_) => SellerAuthController()),
    ChangeNotifierProvider(create: (_) => DeliveryChargesController()),
    ChangeNotifierProvider(create: (_) => PaymentController()),
    ChangeNotifierProvider(create: (_) => FavouriteController()),
    ChangeNotifierProvider(create: (_) => SellerBankAccountController()),
    ChangeNotifierProvider(create: (_) => CouponController()),
    ChangeNotifierProvider(create: (_) => ChatController()),
    ChangeNotifierProvider(create: (_) => LocationController()),
    ChangeNotifierProvider(create: (_) => SearchEventController()),
    ChangeNotifierProvider(create: (_) => UserManageController()),
    ChangeNotifierProvider(create: (_) => PromoCodeController()),
    ChangeNotifierProvider(create: (_) => TranscationController()),
    ChangeNotifierProvider(create: (_) => SelectEventCategoryController()),
    ChangeNotifierProvider(create: (_) => CreateEventController()),
    ChangeNotifierProvider(create: (_) => CreateCategoryController()),
    ChangeNotifierProvider(create: (_) => EventManagementProvider()),
    ChangeNotifierProvider(create: (_) => CategoryManagementController()),
  ], child: MyApp()

      // DevicePreview(enabled: !kReleaseMode, builder: (context) => MyApp()),
      ));
}

// Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
//   await Firebase.initializeApp();
//   print("Handling a background message: ${message.messageId}");
// }

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final appLocale = Provider.of<AppLanguageNotifier>(context).locale;
    return GlobalLoaderOverlay(
      child: SafeArea(
        child: MaterialApp.router(
          title: 'CopCup',
          debugShowCheckedModeBanner: false,
          scaffoldMessengerKey: scaffoldMessengerKey,
          theme: AppTheme.instance.lightTheme,
          routerDelegate: MyAppRouter.router.routerDelegate,
          routeInformationParser: MyAppRouter.router.routeInformationParser,
          routeInformationProvider: MyAppRouter.router.routeInformationProvider,
          locale: appLocale,
          supportedLocales: const [
            Locale(
              'en',
            ),
            Locale(
              'fr',
            ),
          ],
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
        ),
      ),
    );
  }
}

Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  int notificationId = generateRandomId();
  const AndroidNotificationDetails androidPlatformChannelSpecifics =
      AndroidNotificationDetails(
    'your_channel_id',
    'your_channel_name',
    importance: Importance.max,
    priority: Priority.high,
    showWhen: true,
    playSound: true,
    sound: RawResourceAndroidNotificationSound('notification_sound'),
  );

  const NotificationDetails platformChannelSpecifics =
      NotificationDetails(android: androidPlatformChannelSpecifics);

  await FlutterLocalNotificationsPlugin().show(
    notificationId,
    message.notification?.title,
    message.notification?.body,
    platformChannelSpecifics,
    payload: 'item x',
  );
}
