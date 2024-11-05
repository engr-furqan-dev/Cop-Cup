import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_application_copcup/src/features/get_started/provider/color_provider.dart';
import 'package:flutter_application_copcup/src/features/get_started/provider/language_provider.dart';
<<<<<<< HEAD
import 'package:flutter_application_copcup/src/features/seller/auth/seller_provider.dart';
=======
import 'package:flutter_application_copcup/src/features/user/auth/provider/country_picker_provider.dart';
import 'package:flutter_application_copcup/src/features/user/auth/provider/password_visibility_provider.dart';
>>>>>>> e4f0677bee0e4a6a9a074b2c3b2c4c90ee4659a4
import 'package:flutter_application_copcup/src/routes/go_router.dart';
import 'package:flutter_application_copcup/src/theme/app_theme.dart';
import 'package:loader_overlay/loader_overlay.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => RoleSelectionProvider(),
        ),
        ChangeNotifierProvider(
          create: (_) => LanguageProvider(),
        ),
<<<<<<< HEAD
        ChangeNotifierProvider(create: (_) => SellerAuthProvider())
=======
        ChangeNotifierProvider(
          create: (_) => PasswordVisibilityProvider(),
        ),
        ChangeNotifierProvider(
          create: (_) => CheckboxProvider(),
        ),
        ChangeNotifierProvider(
          create: (_) => CountryPickerProvider(),
        ),
>>>>>>> e4f0677bee0e4a6a9a074b2c3b2c4c90ee4659a4
      ],
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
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
        ),
      ),
    );
  }
}
