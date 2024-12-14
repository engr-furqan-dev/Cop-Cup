import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/dashboard/provider/admin_dashboard_controller.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/layouts/mobile_layout/manage_user_mobile_layout.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/layouts/mobile_layout/mobile_dashboard_layout.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/layouts/mobile_layout/mobile_setting.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/layouts/mobile_layout/mobile_support/mobile_support_page.dart';
import 'package:provider/provider.dart';

// ignore: must_be_immutable
class MobileLayout extends StatelessWidget {
  MobileLayout({super.key});

  @override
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
            ? MobileSettingLayout()
            : ManageUserMobileLayout());
  }

  Widget _builddashBoarddrawer(context, index) {
    var m = MediaQuery.of(context).size;

    final navigationProvider = Provider.of<AdminDashboardController>(context);
    bool isActive = navigationProvider.currentIndex == index;

    return Scaffold(
      body: navigationProvider.currentIndex == 0
          ? MobileDashboardLayout()
          : navigationProvider.currentIndex == 1
              ? ManageUserMobileLayout()
              : navigationProvider.currentIndex == 2
                  ? MobileSupportPage()
                  : navigationProvider.currentIndex == 3
                      ? MobileSettingLayout()
                      : Center(child: Text('Are Your sure you want to logout')),
    );
  }
}
