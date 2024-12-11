import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/auth/layout/verified_otp_layout/otp_desktop_layout.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/auth/layout/verified_otp_layout/otp_mobile_layout.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/auth/layout/verified_otp_layout/otp_tablet_layout.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/responsible_layout/responsible_layout.dart';
import 'package:otp_text_field/otp_field.dart';
import 'package:otp_text_field/otp_text_field.dart';

class AdminOtpVerifiedPage extends StatelessWidget {
  AdminOtpVerifiedPage({super.key});

  TextEditingController emailCtrl = TextEditingController();
  TextEditingController passwordCtrl = TextEditingController();
  OtpFieldController otpFieldController = OtpFieldController();

  final _formKey = GlobalKey<FormState>();
  String pinCode = "";
  @override
  Widget build(BuildContext context) {
    var m = MediaQuery.of(context).size;

    return ResponsiveLayout(
        mobileLayout: OtpMobileLayoutPage(),
        tabletLayout: OtpTabletLayoutPage(),
        desktopLayout: OtpDesktopLayoutPage());
  }
}
