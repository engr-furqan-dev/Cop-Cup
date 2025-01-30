import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/app_images.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_container.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/admin_dashboard/layouts/desktop_dashboard_page.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/category_management/page/category_management_desktop_layout.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/contact_us_support/pages/contact_us_desktop.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/event_management/page/event_desktop_layout.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/settings/settings_layouts/desktop_setting_layouts.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/user_management/controller/user_manage_controller.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/user_management/layouts/manage_user_desktop_layout.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/admin_dashboard/provider/admin_dashboard_controller.dart';
import 'package:flutter_application_copcup/src/features/user/profile/provider/user_data_provider.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';

// ignore: must_be_immutable
class DashboardDesktopLayoutPage extends StatefulWidget {
  DashboardDesktopLayoutPage({super.key});

  @override
  State<DashboardDesktopLayoutPage> createState() =>
      _DashboardDesktopLayoutPageState();
}

class _DashboardDesktopLayoutPageState
    extends State<DashboardDesktopLayoutPage> {
  List<String> inActiveIcons = [
    AppIcons.inActiveDashboard,
    AppIcons.adminUserManagement,
    AppIcons.inactiveEventIcon,
    AppIcons.inactiveEventIcon,
    AppIcons.adimmSupportIcon,
    AppIcons.adminSettingIcon,
    AppIcons.adminLogoutIcon
  ];

  List<String> activeIcons = [
    AppIcons.adminDashboard,
    AppIcons.activeUserIcon,
    AppIcons.eventMangementIcon,
    AppIcons.eventMangementIcon,
    AppIcons.activeSupportIcon,
    AppIcons.activeSettingIcon,
    AppIcons.adminLogoutIcon
  ];
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      getUser();
    });

    super.initState();
  }

  getUser() async {
    final provider = Provider.of<UserDataProvider>(context, listen: false);
    await provider.getUsersData();
  }

  List<String> dashBoardTextList = [
    'Dashboard',
    'User Management',
    'Event Management',
    'Category management ',
    'Support',
    'Settings',
    'Logout'
  ];

  @override
  Widget build(BuildContext context) {
    var m = MediaQuery.of(context).size;
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    const rowHeight = 50.0;

    final navigationProvider = Provider.of<AdminDashboardController>(context);
    return Center(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          CustomContainer(
            borderRadius: 8,
            width: m.width * 0.17,
            color: colorScheme(context).secondary,
            padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
            child: Column(
              children: [
                SizedBox(
                  height: m.height * 0.02,
                ),
                _builddashBoarddrawer(context, 0),
                SizedBox(
                  height: m.height * 0.02,
                ),
                _builddashBoarddrawer(context, 1),
                SizedBox(
                  height: m.height * 0.02,
                ),
                _builddashBoarddrawer(context, 2),
                SizedBox(
                  height: m.height * 0.02,
                ),
                _builddashBoarddrawer(context, 3),
                SizedBox(
                  height: m.height * 0.02,
                ),
                _builddashBoarddrawer(context, 4),
                SizedBox(
                  height: m.height * 0.02,
                ),
                _builddashBoarddrawer(context, 5),
                SizedBox(
                  height: m.height * 0.3,
                ),
                _builddashBoarddrawer(context, 6),
              ],
            ),
          ),
          navigationProvider.currentIndex == 0
              ? DesktopDashboardPage()
              : navigationProvider.currentIndex == 1
                  ? ManageUserDesktopLayoutPage()
                  : navigationProvider.currentIndex == 2
                      ? EventDesktopLayout()
                      : navigationProvider.currentIndex == 3
                          ? CategoryManagementDesktopLayout() //Expanded(child: DesktopSettingLayouts())
                          : navigationProvider.currentIndex == 4
                              ? Expanded(child: ContactUsDestopLayoutPage())
                              : navigationProvider.currentIndex == 5
                                  ? Expanded(child: DesktopSettingLayouts())
                                  : SizedBox()
        ],
      ),
    );
  }

  Widget _builddashBoarddrawer(BuildContext context, int index) {
    var m = MediaQuery.of(context).size;
    final navigationProvider = Provider.of<AdminDashboardController>(context);
    bool isActive = navigationProvider.currentIndex == index;

    return GestureDetector(
      onTap: () {
        if (index == 6) {
          _handleLogout(context);
        } else {
          navigationProvider.setCurrentIndex(index);

          bool isActive = navigationProvider.currentIndex == index;
        }
      },
      child: Row(
        children: [
          SizedBox(width: 5),
          SvgPicture.asset(
            isActive ? activeIcons[index] : inActiveIcons[index],
            height: m.width * 0.01,
            color: Colors.white,
          ),
          SizedBox(width: 10),
          Text(
            dashBoardTextList[index],
            overflow: TextOverflow.ellipsis,
            style: textTheme(context).bodySmall?.copyWith(
                color: isActive
                    ? colorScheme(context).surface
                    : colorScheme(context).surface.withOpacity(.5),
                fontSize: m.width * 0.01,
                fontWeight: FontWeight.w500),
          ),
          SizedBox(width: 10),
        ],
      ),
    );
  }

  void _handleLogout(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('Logout'),
        content: Text('Are you sure you want to logout?'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(ctx).pop();
            },
            child: Text('Cancel'),
          ),
          Consumer<UserManageController>(
            builder: (context, provider, child) => TextButton(
              onPressed: () {
                Navigator.of(ctx).pop();
                provider.logout(context);
              },
              child: Text('Logout'),
            ),
          ),
        ],
      ),
    );
  }
}
