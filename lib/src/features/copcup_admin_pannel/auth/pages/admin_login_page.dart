import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/auth/layout/login_layout/desktop_login_layout.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/auth/layout/login_layout/mobile_login_layout.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/auth/layout/login_layout/tablet_login_layout.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/responsible_layout/responsible_layout.dart';

class AdminLoginPage extends StatelessWidget {
  AdminLoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    var m = MediaQuery.of(context).size;
    return ResponsiveLayout(
        mobileLayout: Center(child: MobileLoginLayoutPage()),
        tabletLayout: Center(child: TabletLoginLayout.TabletLoginLayoutPage()),
        desktopLayout: Center(child: DesktopLoginLayoutPage()));
  }
}
