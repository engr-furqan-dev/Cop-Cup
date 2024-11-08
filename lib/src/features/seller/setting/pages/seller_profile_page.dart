import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/app_colors.dart';
import 'package:flutter_application_copcup/src/common/constants/app_images.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_app_bar.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_container.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_switch.dart';
import 'package:flutter_application_copcup/src/features/get_started/pages/choose_language_page.dart';
import 'package:flutter_application_copcup/src/features/seller/setting/provider/seller_setting_provider.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class SellerProfilePage extends StatelessWidget {
  const SellerProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: 'Profile',
        onLeadingPressed: () {
          context.pop();
        },
      ),
      body: Center(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 15.0),
          child: Column(
            children: [
              SizedBox(
                height: 10,
              ),
              Stack(
                alignment: Alignment.bottomRight,
                children: [
                  Container(
                    height: 100,
                    width: 100,
                    decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                            color: colorScheme(context).secondary, width: 1.5)),
                    child: Center(
                      child: Container(
                        height: 90,
                        width: 90,
                        decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            image: DecorationImage(
                                image: AssetImage(AppImages.sellerUser)),
                            border: Border.all(
                                color: colorScheme(context).secondary,
                                width: 2)),
                      ),
                    ),
                  ),
                  CustomContainer(
                    onTap: () {
                      // value.pickImageFromGallery();
                    },
                    height: 30,
                    width: 30,
                    borderRadius: 8,
                    borderColor: colorScheme(context).secondary,
                    borderWidth: 2,
                    child: Center(
                        child: SvgPicture.asset(
                      AppIcons.galleryIcon,
                      height: 13,
                    )),
                    color: colorScheme(context).surface,
                  )
                ],
              ),
              SizedBox(
                height: 8,
              ),
              Text(
                'James S. Hernandez',
                style: textTheme(context)
                    .titleLarge
                    ?.copyWith(fontSize: 20, fontWeight: FontWeight.w600),
              ),
              SizedBox(
                height: 5,
              ),
              Text(
                'hernandex.redial@gmail.ac.in',
                style: textTheme(context).titleLarge?.copyWith(
                    color: AppColor.appGreyColor,
                    fontSize: 11,
                    fontWeight: FontWeight.w600),
              ),
              SizedBox(
                height: 10,
              ),
              CustomContainer(
                padding: EdgeInsets.symmetric(horizontal: 15, vertical: 2),
                borderRadius: 100,
                color: colorScheme(context).secondary,
                child: Text(
                  'View Profile',
                  style: textTheme(context).bodySmall?.copyWith(
                      fontSize: 9, color: colorScheme(context).surface),
                ),
              ),
              SizedBox(
                height: 40,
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
                height: 20,
              ),
              Consumer<SellerSettingProvider>(
                builder: (context, value, child) => CustomContainer(
                  borderColor: colorScheme(context).onSurface.withOpacity(.10),
                  borderRadius: 12,
                  height: 60,
                  child: Row(
                    children: [
                      SizedBox(
                        width: 10,
                      ),
                      CircleAvatar(
                          backgroundColor: AppColor.settingIconColor,
                          radius: 20,
                          child: Center(
                              child: SvgPicture.asset(
                            AppIcons.fillBellIcon,
                            height: 15,
                          ))),
                      SizedBox(
                        width: 15,
                      ),
                      Text('Notifications',
                          style: textTheme(context).bodyMedium?.copyWith(
                              color: AppColor.appGreyColor,
                              fontWeight: FontWeight.w600)),
                      Spacer(),
                      CustomSwitch(
                        value: value.settingSwitch,
                        onChanged: (val) {
                          value.settingSwitchToggle();
                        },
                      )
                    ],
                  ),
                ),
              ),
              SizedBox(
                height: 15,
              ),
              CustomContainer(
                borderColor: colorScheme(context).onSurface.withOpacity(.10),
                borderRadius: 12,
                height: 60,
                child: Row(
                  children: [
                    SizedBox(
                      width: 10,
                    ),
                    CircleAvatar(
                      backgroundColor: AppColor.settingIconColor,
                      radius: 20,
                      child: Center(
                          child: SvgPicture.asset(
                        AppIcons.notificationLanguageIcon,
                        height: 15,
                      )),
                    ),
                    SizedBox(
                      width: 15,
                    ),
                    Text('Language',
                        style: textTheme(context).bodyMedium?.copyWith(
                            color: AppColor.appGreyColor,
                            fontWeight: FontWeight.w600)),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
