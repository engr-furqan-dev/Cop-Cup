import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/app_colors.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/layouts/mobile_layout/setting_page/mobile_account_setting.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/layouts/mobile_layout/setting_page/mobile_login_security_page.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/layouts/mobile_layout/setting_page/mobile_promo_page.dart';

class MobileSettingLayout extends StatefulWidget {
  MobileSettingLayout({super.key});

  @override
  State<MobileSettingLayout> createState() => _MobileSettingLayoutState();
}

class _MobileSettingLayoutState extends State<MobileSettingLayout>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  @override
  void initState() {
    _tabController = TabController(length: 3, vsync: this);
    super.initState();
  }

  Widget build(BuildContext context) {
    var m = MediaQuery.of(context).size;
    return Scaffold(
        body: Expanded(
      child: Column(
        children: [
          TabBar(
            // isScrollable: true,
            // tabAlignment: TabAlignment.start,
            labelColor: colorScheme(context).secondary,
            unselectedLabelColor: AppColor.adminSettingColor,
            controller: _tabController,
            tabs: const [
              Tab(
                text: "Account  Setting",
              ),
              Tab(text: "Login & Security"),
              Tab(text: "Promo Code"),
            ],
          ),
          SizedBox(
            height: 20,
          ),
          Expanded(
            // height: m.height * 0.5,
            child: TabBarView(controller: _tabController, children: [
              MobileAccountSetting(),
              MobileLoginSecurityPage(),
              MobilePromoPage()
            ]),
          )
        ],
      ),
    ));
  }
}
