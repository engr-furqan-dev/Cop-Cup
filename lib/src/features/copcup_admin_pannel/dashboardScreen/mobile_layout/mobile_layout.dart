import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/app_images.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_container.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/dashboard/provider/admin_dashboard_controller.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/layouts/mobile_layout/manage_user_mobile_layout.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/layouts/mobile_layout/mobile_dashboard_layout.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import 'package:flutter_application_copcup/src/common/constants/app_colors.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/layouts/model/manage_user_model.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/layouts/provider/manage_user_provider.dart';

class MobileLayout extends StatelessWidget {
  MobileLayout({super.key});

  @override
  List<String> inActiveIcons = [
    AppIcons.inActiveDashboard,
    AppIcons.adminUserManagement,
    AppIcons.adimmSupportIcon,
    AppIcons.adminSettingIcon,
    AppIcons.adminSettingIcon,
    AppIcons.adminLogoutIcon
  ];

  List<String> activeIcons = [
    AppIcons.adminDashboard,
    AppIcons.activeUserIcon,
    AppIcons.activeSupportIcon,
    AppIcons.activeSettingIcon,
    AppIcons.activeSettingIcon,
    AppIcons.adminLogoutIcon
  ];

  List<String> dashBoardTextList = [
    'Dashboard',
    'User Management',
    'Support',
    'Settings',
    'Settings',
    'Tablet'
  ];
  Widget build(BuildContext context) {
    var m = MediaQuery.of(context).size;
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    const rowHeight = 50.0;

    final navigationProvider = Provider.of<AdminDashboardController>(context);
    return Scaffold(
        drawer: Drawer(
          child: ListView(
            padding: EdgeInsets.zero,
            children: <Widget>[
              DrawerHeader(
                decoration: BoxDecoration(
                  color: Colors.blue,
                ),
                child: Text(
                  'Drawer Header',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                  ),
                ),
              ),
              ListTile(
                title: Text('Item 1'),
                onTap: () {
                  Navigator.pop(context); // Close the drawer
                },
              ),
              ListTile(
                title: Text('Item 2'),
                onTap: () {
                  Navigator.pop(context); // Close the drawer
                },
              ),
            ],
          ),
        ),
        //  Drawer(
        //   backgroundColor: Colors.amber,
        //   child: CustomContainer(
        //     borderRadius: 8,
        //     width: m.width * 0.23,
        //     color: colorScheme(context).secondary,
        //     padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
        //     child: Column(
        //       children: [
        //         SizedBox(
        //           height: m.height * 0.02,
        //         ),
        //         _builddashBoarddrawer(context, 0),
        //         SizedBox(
        //           height: m.height * 0.02,
        //         ),
        //         _builddashBoarddrawer(context, 1),
        //         SizedBox(
        //           height: m.height * 0.02,
        //         ),
        //         _builddashBoarddrawer(context, 2),
        //         SizedBox(
        //           height: m.height * 0.02,
        //         ),
        //         _builddashBoarddrawer(context, 3),
        //         SizedBox(
        //           height: m.height * 0.3,
        //         ),
        //         _builddashBoarddrawer(context, 5),
        //       ],
        //     ),
        //   ),
        // ),

        body: navigationProvider.currentIndex == 0
            ? MobileDashboardLayout()
            : ManageUserMobileLayout());
  }

  Widget _builddashBoarddrawer(context, index) {
    var m = MediaQuery.of(context).size;

    final navigationProvider = Provider.of<AdminDashboardController>(context);
    bool isActive = navigationProvider.currentIndex == index;

    return GestureDetector(
      onTap: () {
        bool isActive = navigationProvider.currentIndex == index;

        navigationProvider.setCurrentIndex(index);
      },
      child: Row(
        children: [
          SizedBox(
            width: 5,
          ),
          SvgPicture.asset(
            isActive ? activeIcons[index] : inActiveIcons[index],
            height: navigationProvider.currentIndex == index
                ? m.width * 0.015
                : m.width * 0.014,
            color: Colors.white,
          ),
          SizedBox(
            width: 10,
          ),
          Text(
            dashBoardTextList[index],
            style: textTheme(context).bodySmall?.copyWith(
                color: isActive
                    ? colorScheme(context).surface
                    : colorScheme(context).surface.withOpacity(.5),
                fontSize: m.width * 0.014,
                fontWeight: FontWeight.w500),
          ),
          SizedBox(
            width: 10,
          ),
        ],
      ),
    );
  }
}
