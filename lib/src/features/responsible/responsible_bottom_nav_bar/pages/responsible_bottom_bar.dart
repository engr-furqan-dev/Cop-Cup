import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/app_colors.dart';
import 'package:flutter_application_copcup/src/common/constants/app_images.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_application_copcup/src/features/responsible/professional_qr/professional_qr_page.dart';
import 'package:flutter_application_copcup/src/features/responsible/responsible_home/pages/responsible_home_page.dart';
import 'package:flutter_application_copcup/src/features/responsible/responsible_home/pages/responsible_stock.dart';
import 'package:flutter_application_copcup/src/features/responsible/responsible_home/pages/responsible_support_request_page.dart';
import 'package:flutter_application_copcup/src/features/responsible/responsible_profile/pages/responsible_profile_page.dart';
import 'package:flutter_application_copcup/src/features/seller/home/pages/seller_qr_page.dart';
import 'package:flutter_application_copcup/src/features/user/chat/pages/inbox_page.dart';

import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';

import '../provider/responsible_bottom_bar.dart';

class ResponsibleBottomBar extends StatelessWidget {
  ResponsibleBottomBar({super.key});

  @override
  Widget _buildNavBarItem(BuildContext context, {required int index}) {
    final navigationProvider = Provider.of<ResponsibleHomeProvider>(context);
    bool isActive = navigationProvider.currentIndex == index;

    return Column(
      children: [
        SizedBox(
          height: 20,
        ),
        GestureDetector(
          child: SvgPicture.asset(
            isActive ? activeIcons[index] : inactiveIcons[index],
            width: 24,
            height: 24,
          ),
          onTap: () {
            navigationProvider.setCurrentIndex(index);
          },
        ),
        Text(
          bottomBarText[index],
          style: textTheme(context).labelSmall?.copyWith(
              fontSize: 8,
              color: isActive
                  ? colorScheme(context).surface
                  : AppColor.appGreyColor.withOpacity(.75)),
        ),
      ],
    );
  }

  final List<String> inactiveIcons = [
    AppIcons.sellerHome,
    AppIcons.sellerStock,
    AppIcons.qrIcon,
    AppIcons.sellerOrder,
    AppIcons.sellerProfile,
  ];

  final List<String> activeIcons = [
    AppIcons.sellerHomeOutline,
    AppIcons.sellerStockOutline,
    AppIcons.qrIcon,
    AppIcons.supportRequestIcon,
    AppIcons.sellerProfileOutline,
  ];
  final List<String> bottomBarText = [
    'Home',
    'Stocks',
    '',
    'Support',
    'Profile',
  ];
  final List<Widget> _pages = [
    ResponsibleHomePage(),
    ResponsibleStock(),
    ProfessionalQrScanPage(),
    InboxPage(),
    ResponsibleProfilePage(),
  ];

  Widget build(BuildContext context) {
    return Consumer<ResponsibleHomeProvider>(
      builder: (context, value, child) => Scaffold(
        body: _pages[value.currentIndex],
        bottomNavigationBar: Stack(
          clipBehavior: Clip.none,
          children: [
            Padding(
              padding: const EdgeInsets.all(5.0),
              child: Container(
                height: 70,
                decoration: BoxDecoration(
                  color: colorScheme(context).secondary,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Consumer(
                  builder: (context, value, child) => Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildNavBarItem(context, index: 0),
                      _buildNavBarItem(context, index: 1),
                      const SizedBox(width: 60),
                      _buildNavBarItem(context, index: 3),
                      _buildNavBarItem(context, index: 4),
                    ],
                  ),
                ),
              ),
            ),
            Positioned(
              top: -20,
              left: MediaQuery.of(context).size.width / 2 - 30,
              child: GestureDetector(
                onTap: () {
                  // navigationProvider.setCurrentIndex(2);
                },
                child: Container(
                    height: 70,
                    width: 65,
                    decoration: BoxDecoration(
                      color: colorScheme(context).surface,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.2),
                          spreadRadius: 2,
                          blurRadius: 8,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        GestureDetector(
                          onTap: () {
                            value.setCurrentIndex(2);
                          },
                          child: CircleAvatar(
                            radius: 26,
                            backgroundColor: colorScheme(context).secondary,
                            child: Center(
                              child: SvgPicture.asset(
                                AppIcons.qrIcon,
                                color: Theme.of(context).colorScheme.surface,
                                width: 30,
                                height: 30,
                              ),
                            ),
                          ),
                        )
                      ],
                    )),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
