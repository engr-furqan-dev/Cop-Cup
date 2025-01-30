import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/app_colors.dart';
import 'package:flutter_application_copcup/src/common/constants/app_images.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_application_copcup/src/common/constants/static_data.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_container.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/admin_dashboard/layouts/mobile_dashboard_layout.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/category_management/page/category_management_mobile_layout.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/contact_us_support/pages/contact_us_mobile.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/event_management/page/mobile_event_management.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/event_view_page/pages/event_view_mobile_layout.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/user_management/layouts/manage_user_mobile_layout.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/settings/settings_layouts/mobile_setting.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/admin_dashboard/provider/admin_dashboard_controller.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/drawer/layouts/tablet_layout.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/drawer/layouts/desktop_layout.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/admin_dashboard/widget/mobile_drawer_widget.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/responsible_layout/responsible_layout.dart';
import 'package:flutter_application_copcup/src/features/user/profile/provider/user_data_provider.dart';
import 'package:provider/provider.dart';

class AdminDashboard extends StatefulWidget {
  const AdminDashboard({super.key});

  @override
  State<AdminDashboard> createState() => _AdminDashboardState();
}

class _AdminDashboardState extends State<AdminDashboard> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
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
    // checkLoginStatus();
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
              child: Consumer<UserDataProvider>(
                  builder: (context, provider, child) {
                // log(provider.user!.id.toString());
                log('${StaticData.userId}');

                final user = provider.user;
                log(user.toString());
                log(user?.image.toString() ?? '');
                if (user == null) {
                  return Center(child: CircularProgressIndicator());
                }
                return Row(
                  children: [
                    GestureDetector(
                      onTap: () {
                        if (m.width < 600) {
                          _scaffoldKey.currentState?.openDrawer();
                        }
                      },
                      child: Image.network(
                        AppImages.copcupLogo,
                        height: 40,
                      ),
                    ),
                    Spacer(),
                    Text(
                      user.name,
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
                                  Border.all(color: AppColor.adminBorderColor),
                            ),
                            child: Image.network(
                              user.image ??
                                  'https://static.vecteezy.com/system/resources/previews/026/829/465/non_2x/beautiful-girl-with-autumn-leaves-photo.jpg',
                              loadingBuilder: (BuildContext context,
                                  Widget child,
                                  ImageChunkEvent? loadingProgress) {
                                if (loadingProgress == null) {
                                  return child;
                                } else {
                                  return Center(
                                    child: CircularProgressIndicator(
                                      value:
                                          loadingProgress.expectedTotalBytes !=
                                                  null
                                              ? loadingProgress
                                                      .cumulativeBytesLoaded /
                                                  (loadingProgress
                                                          .expectedTotalBytes ??
                                                      1)
                                              : null,
                                    ),
                                  );
                                }
                              },
                              errorBuilder: (context, error, stackTrace) {
                                return Icon(Icons.error, color: Colors.red);
                              },
                            )),
                      ),
                    ),
                    Icon(
                      Icons.keyboard_arrow_down_outlined,
                      color: AppColor.adminBorderColor,
                    )
                  ],
                );
              }),
            ),
          )),
      body: ResponsiveLayout(
          mobileLayout: navigationProvider.currentIndex == 0
              ? CategoryManagementMobileLayout() //MobileDashboardLayout()
              : navigationProvider.currentIndex == 1
                  ? ManageUserMobileLayout()
                  : navigationProvider.currentIndex == 2
                      ? MobileEventManagement()
                      : navigationProvider.currentIndex == 3
                          ? CategoryManagementMobileLayout() // MobileSettingLayout()
                          : navigationProvider.currentIndex == 4
                              ? ContactUsMobileLayoutPage()
                              : Center(
                                  child:
                                      Text('Are Your sure you want to logout')),
          tabletLayout: TabletLayouts(),
          desktopLayout: DashboardDesktopLayoutPage()),
    );
  }
}
