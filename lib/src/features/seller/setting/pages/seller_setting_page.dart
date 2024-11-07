import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/app_colors.dart';
import 'package:flutter_application_copcup/src/common/constants/app_images.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_buton.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_container.dart';
import 'package:flutter_application_copcup/src/features/seller/setting/widget/setting_row_widget.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SellerSettingPage extends StatelessWidget {
  const SellerSettingPage({super.key});

  @override
  Widget build(BuildContext context) {
    var m = MediaQuery.of(context).size;
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 15.0),
        child: Stack(
          alignment: Alignment.topCenter,
          children: [
            SizedBox(
              height: m.height * 0.9,
              child: Center(
                child: CustomContainer(
                  height: m.height * 0.75,
                  // padding: EdgeInsets.symmetric(vertical: 5.0),
                  width: m.width * 0.9,
                  borderRadius: 16,
                  borderColor: colorScheme(context).secondary,
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 10.0),
                    child: Column(
                      children: [
                        SizedBox(
                          child: Column(
                            children: [
                              SizedBox(
                                height: 50,
                              ),
                              Text(
                                'James S. Hernandez',
                                style: textTheme(context).titleLarge?.copyWith(
                                    fontSize: 20, fontWeight: FontWeight.w600),
                              ),
                              SizedBox(
                                height: 5,
                              ),
                              Text(
                                'hernandex.redial@gmail.ac.in',
                                style: textTheme(context).titleLarge?.copyWith(
                                    color: AppColor.appGreyColor,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(
                          height: 15,
                        ),
                        Align(
                          alignment: Alignment.centerLeft,
                          child: Padding(
                            padding:
                                const EdgeInsets.symmetric(horizontal: 5.0),
                            child: Text(
                              'My Setting',
                              style: textTheme(context).titleLarge?.copyWith(
                                  color: colorScheme(context).onSurface,
                                  fontSize: 20,
                                  fontWeight: FontWeight.w500),
                            ),
                          ),
                        ),
                        SizedBox(
                          height: 10,
                        ),
                        SettingRowWidget(
                          ontap: () {},
                          iconImage: AppIcons.sellerProfileOutline,
                          settingName: 'Profile',
                        ),
                        SizedBox(
                          height: 10,
                        ),
                        SettingRowWidget(
                          iconImage: AppIcons.bellIcon,
                          settingName: 'Notifications',
                        ),
                        SizedBox(
                          height: 10,
                        ),
                        SettingRowWidget(
                          iconImage: AppIcons.sellerProfileOutline,
                          settingName: 'Personal data management',
                        ),
                        SizedBox(
                          height: 10,
                        ),
                        SettingRowWidget(
                          iconImage: AppIcons.sellerApplicationIcon,
                          settingName: 'Application theme management',
                        ),
                        SizedBox(
                          height: 10,
                        ),
                        SettingRowWidget(
                          iconImage: AppIcons.sellerPrivacyIcon,
                          settingName: 'Maximum Order Limits',
                        ),
                        SizedBox(
                          height: 10,
                        ),
                        SettingRowWidget(
                          iconImage: AppIcons.sellerPrivacyIcon,
                          settingName: 'Privacy',
                        ),
                        SizedBox(
                          height: 20,
                        ),
                        Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            'General information',
                            style: textTheme(context).titleMedium?.copyWith(
                                fontWeight: FontWeight.w500,
                                fontSize: 18,
                                letterSpacing: 0.2),
                          ),
                        ),
                        SizedBox(
                          height: 10,
                        ),
                        SettingRowWidget(
                          iconImage: AppIcons.sellerHelpIcon,
                          settingName: 'Help',
                        ),
                        SizedBox(
                          height: 10,
                        ),
                        SettingRowWidget(
                          iconImage: AppIcons.sellerLanguageIcon,
                          settingName: 'Language',
                          forwardIcon: Row(
                            children: [
                              Text(
                                'English (US)',
                                style: textTheme(context).bodyMedium?.copyWith(
                                    fontWeight: FontWeight.w700,
                                    color: colorScheme(context).secondary),
                              ),
                              Icon(Icons.arrow_forward_ios_outlined)
                            ],
                          ),
                        ),
                        SizedBox(
                          height: 20,
                        ),
                        CustomButton(
                          text: 'Logout',
                          onPressed: () {},
                          height: 54,
                          arrowCircleRadius: 22,
                          borderColor: colorScheme(context).secondary,
                          iconColor: colorScheme(context).surface,
                          arrowCircleColor: colorScheme(context).secondary,
                          backgroundColor: colorScheme(context).surface,
                          textColor: colorScheme(context).secondary,
                          boxShadow: [BoxShadow()],
                        )
                      ],
                    ),
                  ),
                ),
              ),
            ),
            Container(
              height: 90,
              width: 90,
              decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  image:
                      DecorationImage(image: AssetImage(AppImages.sellerUser)),
                  border: Border.all(
                      color: colorScheme(context).secondary, width: 2)),
            ),

            // CircleAvatar(
            //   radius: 30,
            //   backgroundColor: Colors.amber,
            //   child: Image.asset(
            //     AppImages.userImage,
            //     fit: BoxFit.cover,
            //   ),
            // )
          ],
        ),
      ),
    );
  }
}
