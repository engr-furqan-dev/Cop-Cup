import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/app_colors.dart';
import 'package:flutter_application_copcup/src/common/constants/app_images.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_container.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/dashboardScreen/mobile_layout/mobile_layout.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/layouts/desktop_layouts/desktop_setting_layouts.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/layouts/mobile_layout/manage_user_mobile_layout.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/layouts/mobile_layout/mobile_dashboard_layout.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/layouts/mobile_layout/mobile_setting.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/layouts/mobile_layout/mobile_support/mobile_support_page.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/layouts/tablet_layout/manage_user_tablet_layout.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/dashboard/provider/admin_dashboard_controller.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/dashboardScreen/layout/tablet_layout.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/dashboardScreen/layout/desktop_layout.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/layouts/widget/mobile_drawer_widget.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/responsible_layout/responsible_layout.dart';
import 'package:provider/provider.dart';

class AdminDashboard extends StatelessWidget {
  AdminDashboard({super.key});

  @override
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  Widget build(BuildContext context) {
    var m = MediaQuery.of(context).size;

    final navigationProvider = Provider.of<AdminDashboardController>(context);

    return Scaffold(
      key: _scaffoldKey,
      drawer: m.width < 600 ? MobileDrawerWidget() : null,
      appBar: PreferredSize(
          preferredSize: Size(m.width - 30, 80),
          child: CustomContainer(
            padding: EdgeInsets.symmetric(vertical: 5, horizontal: 0),
            margin: EdgeInsets.symmetric(horizontal: 15, vertical: 5),
            borderRadius: 12,
            color: colorScheme(context).surface,
            boxShadow: [
              BoxShadow(
                  offset: Offset(0, 4),
                  blurRadius: 30,
                  color: colorScheme(context).secondary.withOpacity(.1))
            ],
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15.0),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () {
                      if (m.width < 600) {
                        _scaffoldKey.currentState?.openDrawer();
                      }
                    },
                    child: Image.asset(
                      AppImages.copcupLogo,
                      height: 40,
                    ),
                  ),
                  Spacer(),
                  Text(
                    'Sam Roberts',
                    style: textTheme(context).bodySmall?.copyWith(
                          color: AppColor.adminTextColor,
                          fontWeight: FontWeight.w500,
                          fontSize: 15,
                        ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10.0),
                    child: InkWell(
                      onTap: () {},
                      child: Container(
                        height: 42,
                        width: 42,
                        padding: EdgeInsets.all(4),
                        decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border:
                                Border.all(color: AppColor.adminBorderColor)),
                        child: Image.asset(AppImages.userImage),
                      ),
                    ),
                  ),
                  Icon(
                    Icons.keyboard_arrow_down_outlined,
                    color: AppColor.adminBorderColor,
                  )
                ],
              ),
            ),
          )),
      body: ResponsiveLayout(
          mobileLayout: navigationProvider.currentIndex == 0
              ? MobileDashboardLayout()
              : navigationProvider.currentIndex == 1
                  ? ManageUserMobileLayout()
                  : navigationProvider.currentIndex == 2
                      ? MobileSupportPage()
                      : navigationProvider.currentIndex == 3
                          ? MobileSettingLayout()
                          : Center(
                              child: Text('Are Your sure you want to logout')),
          tabletLayout: TabletLayouts(),
          desktopLayout: DashboardDesktopLayoutPage()),
    );
  }
}
