import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/app_colors.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/layouts/desktop_layouts/setting_page/account_setting.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/layouts/desktop_layouts/setting_page/admin_login_security_page.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/layouts/desktop_layouts/setting_page/admin_promo_page.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/layouts/tablet_layout/setting_page/tablet_account_setting.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/layouts/tablet_layout/setting_page/tablet_login_security_page.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/layouts/tablet_layout/setting_page/tablet_promo_page.dart';

class TabletSettingLayout extends StatefulWidget {
  TabletSettingLayout({super.key});

  @override
  State<TabletSettingLayout> createState() => _TabletSettingLayoutState();
}

class _TabletSettingLayoutState extends State<TabletSettingLayout>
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
            isScrollable: true,
            tabAlignment: TabAlignment.start,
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
              TabletAccountSetting(),
              TabletLoginSecurityPage(),
              TabletPromoPage()
            ]),
          )
        ],
      ),
    ));
  }
}
