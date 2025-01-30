import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/app_images.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_container.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/admin_dashboard/layouts/dashboard_tablet_layout.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/admin_dashboard/provider/admin_dashboard_controller.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/category_management/page/category_management_tablet_layout.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/event_management/page/tablet_event_management.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/event_view_page/pages/event_view_tabletLayout.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/user_management/controller/user_manage_controller.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/user_management/layouts/manage_user_tablet_layout.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/settings/settings_layouts/tablet_setting.dart';
import 'package:flutter_application_copcup/src/features/user/profile/provider/user_data_provider.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';

// ignore: must_be_immutable
class TabletLayouts extends StatefulWidget {
  TabletLayouts({super.key});

  @override
  State<TabletLayouts> createState() => _TabletLayoutsState();
}

class _TabletLayoutsState extends State<TabletLayouts> {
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

  List<String> dashBoardTextList = [
    'Dashboard',
    'User Management',
    'Event Management',
    'Category management ',
    'Support',
    'Settings',
    'Logout'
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

  @override
  Widget build(BuildContext context) {
    var m = MediaQuery.of(context).size;

    final navigationProvider = Provider.of<AdminDashboardController>(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            CustomContainer(
              borderRadius: 8,
              width: m.width * 0.25,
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
                    height: m.height * 0.3,
                  ),
                  _builddashBoarddrawer(context, 5),
                ],
              ),
            ),
            navigationProvider.currentIndex == 0
                ? DashboardTabletLayout() // EventCategoryTabletLayout() //TabletEventManagement() //DashboardTabletLayout()
                : navigationProvider.currentIndex == 1
                    ? ManageUserTabletLayout()
                    : navigationProvider.currentIndex == 2
                        ? TabletEventManagement() //ContactUsTabletLayoutPage()
                        : navigationProvider.currentIndex == 3
                            ? CategoryManagementTabletLayout() //Expanded(child: TabletSettingLayout())
                            : navigationProvider.currentIndex == 4
                                ? Expanded(child: TabletSettingLayout())
                                : SizedBox()
          ],
        ),
      ),
    );
  }

  Widget _builddashBoarddrawer(context, index) {
    var m = MediaQuery.of(context).size;

    final navigationProvider = Provider.of<AdminDashboardController>(context);
    bool isActive = navigationProvider.currentIndex == index;

    return GestureDetector(
      onTap: () {
        if (index == 5) {
          _handleLogout(context);
        } else {
          navigationProvider.setCurrentIndex(index);
          bool isActive = navigationProvider.currentIndex == index;
        }
      },
      child: Row(
        children: [
          SizedBox(
            width: 5,
          ),
          SvgPicture.asset(
            isActive ? activeIcons[index] : inActiveIcons[index],
            height: m.width * 0.014,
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
                fontSize: m.width * 0.013,
                fontWeight: FontWeight.w500),
          ),
          SizedBox(
            width: 10,
          ),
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
