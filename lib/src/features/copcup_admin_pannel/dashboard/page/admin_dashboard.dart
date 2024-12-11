import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/app_colors.dart';
import 'package:flutter_application_copcup/src/common/constants/app_images.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_container.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/dashboardScreen/mobile_layout/mobile_layout.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/layouts/tablet_layout/manage_user_tablet_layout.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/dashboard/provider/admin_dashboard_controller.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/dashboardScreen/layout/dashboard_tablet_layout.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/dashboardScreen/layout/desktop_layout.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/responsible_layout/responsible_layout.dart';
import 'package:provider/provider.dart';

class AdminDashboard extends StatelessWidget {
  AdminDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    var m = MediaQuery.of(context).size;

    final navigationProvider = Provider.of<AdminDashboardController>(context);

    return Scaffold(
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
                    Image.asset(
                      AppImages.copcupLogo,
                      height: 40,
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
                        onTap: () {
                          log('message /////');
                        },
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
            mobileLayout: MobileLayout(),
            tabletLayout: TabletLayouts(),
            desktopLayout: DashboardDesktopLayoutPage()));
  }
}
