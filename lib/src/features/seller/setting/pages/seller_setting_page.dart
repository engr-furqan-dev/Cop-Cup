import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/app_colors.dart';
import 'package:flutter_application_copcup/src/common/constants/app_images.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_buton.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_container.dart';
import 'package:flutter_application_copcup/src/features/get_started/provider/language_provider.dart';

import 'package:flutter_application_copcup/src/features/seller/setting/provider/seller_setting_provider.dart';
import 'package:flutter_application_copcup/src/features/seller/setting/widget/setting_row_widget.dart';
import 'package:flutter_application_copcup/src/features/seller/setting/widget/seller_logout_dialogue.dart';
import 'package:flutter_application_copcup/src/routes/go_router.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class SellerSettingPage extends StatelessWidget {
  const SellerSettingPage({super.key});

  @override
  Widget build(BuildContext context) {
    var m = MediaQuery.of(context).size;
    return Scaffold(
      body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 15.0),
          child: Align(
            alignment: Alignment.bottomCenter,
            child: Stack(
              alignment: Alignment.topCenter,
              children: [
                SizedBox(
                  height: m.height * 0.8,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      CustomContainer(
                        height: m.height * 0.75,
                        width: m.width * 0.9,
                        borderRadius: 16,
                        borderColor: colorScheme(context).secondary,
                        child: Padding(
                          padding: EdgeInsets.symmetric(horizontal: 10.0),
                          child: SingleChildScrollView(
                            child: Column(
                              children: [
                                SizedBox(
                                  height: 60,
                                ),
                                Text(
                                  'James S. Hernandez',
                                  style: textTheme(context)
                                      .titleLarge
                                      ?.copyWith(
                                          fontSize: 20,
                                          fontWeight: FontWeight.w600),
                                ),
                                SizedBox(
                                  height: 5,
                                ),
                                Text(
                                  'hernandex.redial@gmail.ac.in',
                                  style: textTheme(context)
                                      .titleLarge
                                      ?.copyWith(
                                          color: AppColor.appGreyColor,
                                          fontSize: 11,
                                          fontWeight: FontWeight.w600),
                                ),
                                SizedBox(
                                  height: 29,
                                ),
                                Align(
                                  alignment: Alignment.centerLeft,
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 5.0),
                                    child: Text(
                                      'My Setting',
                                      style: textTheme(context)
                                          .titleLarge
                                          ?.copyWith(
                                              color: colorScheme(context)
                                                  .onSurface,
                                              fontSize: 20,
                                              fontWeight: FontWeight.w500),
                                    ),
                                  ),
                                ),
                                SizedBox(
                                  height: 10,
                                ),
                                SettingRowWidget(
                                  ontap: () {
                                    context
                                        .pushNamed(AppRoute.sellerProfilePage);
                                  },
                                  iconImage: AppIcons.sellerProfileOutline,
                                  settingName: 'Profile',
                                ),
                                SizedBox(
                                  height: 10,
                                ),
                                SettingRowWidget(
                                  ontap: () {
                                    context.pushNamed(
                                        AppRoute.sellerNotificationPage);
                                  },
                                  iconImage: AppIcons.bellIcon,
                                  settingName: 'Notifications',
                                ),
                                SizedBox(
                                  height: 10,
                                ),
                                SettingRowWidget(
                                  iconImage: AppIcons.sellerProfileOutline,
                                  settingName: 'Personal data management',
                                  ontap: () {
                                    context.pushNamed(
                                        AppRoute.sellerContactUsPage);
                                  },
                                ),
                                SizedBox(
                                  height: 10,
                                ),
                                SettingRowWidget(
                                  iconImage: AppIcons.sellerProfileOutline,
                                  settingName: 'Contact Us',
                                  ontap: () {
                                    context.pushNamed(
                                        AppRoute.sellerContactUsPage);
                                  },
                                ),
                                SizedBox(
                                  height: 10,
                                ),
                                SettingRowWidget(
                                  iconImage: AppIcons.sellerProfileOutline,
                                  settingName: 'Terms & Conditions',
                                  ontap: () {
                                    context.pushNamed(
                                        AppRoute.sellerTermAndConditionPage);
                                  },
                                ),
                                SizedBox(
                                  height: 10,
                                ),
                                SettingRowWidget(
                                  // ontap: () {
                                  // },
                                  iconImage: AppIcons.sellerApplicationIcon,
                                  settingName: 'Application theme management',
                                ),
                                SizedBox(
                                  height: 10,
                                ),
                                SettingRowWidget(
                                  ontap: () {
                                    context.pushNamed(
                                        AppRoute.sellerMaximumOrderPage);
                                  },
                                  iconImage: AppIcons.sellerPrivacyIcon,
                                  settingName: 'Maximum Order Limits',
                                ),
                                SizedBox(
                                  height: 10,
                                ),
                                SettingRowWidget(
                                  ontap: () {
                                    context.pushNamed(AppRoute.allCoupon);
                                  },
                                  iconImage: AppIcons.cuponIcon,
                                  settingName: 'Coupons',
                                ),
                                SizedBox(
                                  height: 10,
                                ),
                                SettingRowWidget(
                                  ontap: () {
                                    // context.goNamed(
                                    //     AppRoute.sellerTermAndConditionPage);
                                  },
                                  iconImage: AppIcons.sellerPrivacyIcon,
                                  settingName: 'Privacy',
                                ),
                                SizedBox(
                                  height: 10,
                                ),
                                SettingRowWidget(
                                  ontap: () {
                                    context.pushNamed(AppRoute.sellerFAQSPage);
                                  },
                                  iconImage: AppIcons.sellerPrivacyIcon,
                                  settingName: 'FAQS',
                                ),
                                SizedBox(
                                  height: 20,
                                ),
                                Align(
                                  alignment: Alignment.centerLeft,
                                  child: Text(
                                    'General information',
                                    style: textTheme(context)
                                        .titleMedium
                                        ?.copyWith(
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
                                  ontap: () {
                                    context
                                        .pushNamed(AppRoute.chooseLanguagePage);
                                  },
                                  iconImage: AppIcons.sellerLanguageIcon,
                                  settingName: 'Language',
                                  forwardIcon: Row(
                                    children: [
                                      Text(
                                        context
                                                .watch<LanguageProvider>()
                                                .selectedLanguage ??
                                            'Select Language',
                                        style: textTheme(context)
                                            .bodyMedium
                                            ?.copyWith(
                                              fontWeight: FontWeight.w700,
                                              color: colorScheme(context)
                                                  .secondary,
                                            ),
                                      ),
                                      Icon(Icons.arrow_forward_ios_outlined)
                                    ],
                                  ),
                                ),
                                SizedBox(
                                  height: 80,
                                ),
                                CustomButton(
                                  text: 'Logout',
                                  onPressed: () {
                                    showModalBottomSheet(
                                        context: context,
                                        shape: Border.all(),
                                        builder: (context) =>
                                            SellerLogOutDialogue());
                                  },
                                  height: 54,
                                  arrowCircleRadius: 22,
                                  borderColor: colorScheme(context).secondary,
                                  iconColor: colorScheme(context).surface,
                                  arrowCircleColor:
                                      colorScheme(context).secondary,
                                  backgroundColor: colorScheme(context).surface,
                                  textColor: colorScheme(context).secondary,
                                  boxShadow: [BoxShadow()],
                                ),
                                SizedBox(
                                  height: 20,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Consumer<SellerSettingProvider>(
                  builder: (context, value, child) => Stack(
                    alignment: Alignment.bottomRight,
                    children: [
                      Container(
                        height: 90,
                        width: 90,
                        decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            image: value.imageFile != null
                                ? DecorationImage(
                                    image: FileImage(value.imageFile!),
                                    fit: BoxFit.cover)
                                : DecorationImage(
                                    image: AssetImage(AppImages.sellerUser)),
                            border: Border.all(
                                color: colorScheme(context).secondary,
                                width: 2)),
                      ),
                      CustomContainer(
                        onTap: () {
                          showModalBottomSheet(
                            context: context,
                            shape: Border.all(),
                            builder: (context) => CustomContainer(
                                height: m.height * 0.2,
                                color: colorScheme(context).surface,
                                child: Column(
                                  children: [
                                    SizedBox(
                                      height: 20,
                                    ),
                                    Text(
                                      'Pick Image ',
                                      style: textTheme(context)
                                          .titleSmall
                                          ?.copyWith(
                                              color: colorScheme(context)
                                                  .onSurface),
                                    ),
                                    SizedBox(
                                      height: 20,
                                    ),
                                    Column(
                                      children: List.generate(2, (index) {
                                        return Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child: GestureDetector(
                                            onTap: () {
                                              value.selectImageIndex(index);
                                              value.pickImageFromGallery();
                                              Navigator.pop(context);
                                            },
                                            child: Row(
                                              children: [
                                                SizedBox(
                                                  width: 30,
                                                ),
                                                index == 0
                                                    ? Icon(Icons
                                                        .camera_alt_outlined)
                                                    : SvgPicture.asset(
                                                        AppIcons.galleryIcon,
                                                        color:
                                                            colorScheme(context)
                                                                .onSurface,
                                                      ),
                                                SizedBox(
                                                  width: 20,
                                                ),
                                                Text(
                                                  index == 0
                                                      ? 'Camera'
                                                      : 'Gallery',
                                                  style: textTheme(context)
                                                      .titleSmall
                                                      ?.copyWith(
                                                          color: colorScheme(
                                                                  context)
                                                              .onSurface),
                                                ),
                                              ],
                                            ),
                                          ),
                                        );
                                      }),
                                    ),
                                  ],
                                )),
                          );
                        },
                        height: 28,
                        width: 28,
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
                ),
              ],
            ),
          )),
    );
  }
}
