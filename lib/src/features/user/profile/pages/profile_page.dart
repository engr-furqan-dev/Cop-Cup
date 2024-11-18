import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/app_colors.dart';
import 'package:flutter_application_copcup/src/common/constants/app_images.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_app_bar.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_container.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_switch.dart';
import 'package:flutter_application_copcup/src/routes/go_router.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import '../../../seller/setting/provider/seller_setting_provider.dart';

class ProfilePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final ImagePicker _picker = ImagePicker();
    final ValueNotifier<File?> _profileImageNotifier =
        ValueNotifier<File?>(null);

    Future<void> _pickImage() async {
      final pickedFile = await _picker.pickImage(source: ImageSource.gallery);

      if (pickedFile != null) {
        _profileImageNotifier.value = File(pickedFile.path);
      }
    }

    return Scaffold(
      appBar: CustomAppBar(
        title: AppLocalizations.of(context)!.profilePageTitle,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Center(
                child: Stack(
                  children: [
                    Container(
                      height: 110,
                      width: 130,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: colorScheme(context).primary),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          ValueListenableBuilder<File?>(
                            valueListenable: _profileImageNotifier,
                            builder: (context, profileImage, child) {
                              return CircleAvatar(
                                radius: 50,
                                backgroundImage: NetworkImage(
                                    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSwRPWpO-12m19irKlg8znjldmcZs5PO97B6A&s'), // Default image URL
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                    // Positioned(
                    //   bottom: 0,
                    //   right: 0,
                    //   child: GestureDetector(
                    //     onTap: () {},
                    //     child: Container(
                    //       padding: EdgeInsets.all(6),
                    //       decoration: BoxDecoration(
                    //         border: Border.all(
                    //             color: colorScheme(context).primary, width: 4),
                    //         borderRadius: BorderRadius.circular(12),
                    //         color: colorScheme(context).surface,
                    //       ),
                    //       child: Icon(Icons.photo_outlined,
                    //           color: colorScheme(context).primary, size: 20),
                    //     ),
                    //   ),
                    // ),
                  ],
                ),
              ),
              SizedBox(height: 10),
              Text(
                "James S. Hernandez",
                style: textTheme(context).headlineMedium?.copyWith(
                    fontSize: 24,
                    color: colorScheme(context).onSurface,
                    fontWeight: FontWeight.w600),
              ),
              SizedBox(height: 10),
              Text(
                "hernandex.redial@gmail.ac.in",
                style: textTheme(context).bodySmall?.copyWith(
                    fontSize: 13,
                    color: colorScheme(context).onSurface.withOpacity(0.4),
                    fontWeight: FontWeight.w700),
              ),
              SizedBox(height: 10),
              ElevatedButton(
                onPressed: () {
                  context.pushNamed(AppRoute.editProfilePage);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: colorScheme(context).primary,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
                child: Text(
                  AppLocalizations.of(context)!.editProfileTitle,
                  style: textTheme(context).labelSmall?.copyWith(
                      color: colorScheme(context).surface,
                      fontWeight: FontWeight.w400),
                ),
              ),
              SizedBox(height: 20),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  AppLocalizations.of(context)!.generalInformationTitle,
                  style: textTheme(context).headlineSmall?.copyWith(
                      color: colorScheme(context).onSurface,
                      fontWeight: FontWeight.w500),
                ),
              ),
              SizedBox(height: 10),
              GestureDetector(
                onTap: () {
                  context.pushNamed(AppRoute.editProfilePage);
                },
                child: SettingsOption(
                  imagesvg: AppIcons.profileInActiveIcon,
                  title: AppLocalizations.of(context)!.editProfileTitle,
                  trailing: Icon(
                    Icons.arrow_forward,
                    color: colorScheme(context).primary,
                    size: 18,
                  ),
                ),
              ),
              SizedBox(height: 10),
              GestureDetector(
                onTap: () {
                  context.pushNamed(AppRoute.notificationsPage);
                },
                child: Consumer<SellerSettingProvider>(
                  builder: (context, value, child) => CustomContainer(
                    borderColor:
                        colorScheme(context).onSurface.withOpacity(0.15),
                    borderRadius: 12,
                    height: 60,
                    child: Row(
                      children: [
                        SizedBox(
                          width: 10,
                        ),
                        CircleAvatar(
                            backgroundColor:
                                colorScheme(context).onSurface.withOpacity(0.2),
                            radius: 20,
                            child: Center(
                                child: SvgPicture.asset(
                              AppIcons.fillBellIcon,
                              height: 15,
                            ))),
                        SizedBox(
                          width: 15,
                        ),
                        Text(AppLocalizations.of(context)!.notificationTitle,
                            style: textTheme(context).bodyMedium?.copyWith(
                                color: AppColor.appGreyColor,
                                fontWeight: FontWeight.w600)),
                        Spacer(),
                        CustomSwitch(
                          activeTrackColor: colorScheme(context).primary,
                          value: value.settingSwitch,
                          onChanged: (val) {
                            value.settingSwitchToggle();
                          },
                        )
                      ],
                    ),
                  ),
                ),
              ),
              GestureDetector(
                onTap: () {
                  context.pushNamed(AppRoute.chooseLanguagePage);
                },
                child: SettingsOption(
                  imagesvg: AppIcons.languageXaIcon,
                  title: AppLocalizations.of(context)!.languageOption,
                  trailing: Icon(
                    Icons.arrow_forward,
                    color: colorScheme(context).primary,
                    size: 18,
                  ),
                ),
              ),
              GestureDetector(
                onTap: () {
                  context.pushNamed(AppRoute.changePasswordPage);
                },
                child: SettingsOption(
                  imagesvg: AppIcons.lockIcon,
                  title: AppLocalizations.of(context)!.changePasswordTitle,
                  trailing: Icon(
                    Icons.arrow_forward,
                    color: colorScheme(context).primary,
                    size: 18,
                  ),
                ),
              ),
              GestureDetector(
                onTap: () {
                  _showDeleteBottomSheet(context);
                },
                child: SettingsOption(
                  imagesvg: AppIcons.deleteIcon1,
                  title: AppLocalizations.of(context)!.deleteAccountOption,
                  trailing: Icon(
                    Icons.arrow_forward,
                    color: colorScheme(context).primary,
                    size: 18,
                  ),
                ),
              ),
              GestureDetector(
                onTap: () {
                  context.pushNamed(AppRoute.transactionPage);
                },
                child: SettingsOption(
                  imagesvg: AppIcons.profileInActiveIcon,
                  title: AppLocalizations.of(context)!.transactionOption,
                  trailing: Icon(
                    Icons.arrow_forward,
                    color: colorScheme(context).primary,
                    size: 18,
                  ),
                ),
              ),
              GestureDetector(
                onTap: () {
                  context.pushNamed(AppRoute.termsConditionPage);
                },
                child: SettingsOption(
                  imagesvg: AppIcons.termsConditionIcon,
                  title: AppLocalizations.of(context)!.termsConditionOption,
                  trailing: Icon(
                    Icons.arrow_forward,
                    color: colorScheme(context).primary,
                    size: 18,
                  ),
                ),
              ),
              GestureDetector(
                onTap: () {
                  _showLogoutBottomSheet(context);
                },
                child: SettingsOption(
                  imagesvg: AppIcons.logOutIcon,
                  title: AppLocalizations.of(context)!.logoutOption,
                  trailing: Icon(
                    Icons.arrow_forward,
                    color: colorScheme(context).primary,
                    size: 18,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

void _showDeleteBottomSheet(BuildContext context) {
  final size = MediaQuery.of(context).size;
  showModalBottomSheet(
    context: context,
    backgroundColor: Colors.white,
    builder: (BuildContext context) {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 30),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              AppLocalizations.of(context)!.deleteConfirmation,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SizedBox(
                  width: size.width * 0.4,
                  height: size.height * 0.07,
                  child: ElevatedButton(
                    onPressed: () {
                      context.pop();
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: colorScheme(context).surface,
                      shape: RoundedRectangleBorder(
                        side: BorderSide(color: colorScheme(context).primary),
                        borderRadius: BorderRadius.circular(30.0),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(AppLocalizations.of(context)!.cancelButton,
                            style: textTheme(context).titleSmall?.copyWith(
                                color: colorScheme(context).primary,
                                fontWeight: FontWeight.w600)),
                        SizedBox(
                          width: 13,
                        ),
                        CircleAvatar(
                          radius: 15,
                          backgroundColor: colorScheme(context).primary,
                          child: Icon(
                            Icons.arrow_forward,
                            color: colorScheme(context).surface,
                            size: 15.0,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(
                  width: size.width * 0.48,
                  height: size.height * 0.07,
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: colorScheme(context).primary,
                      shape: RoundedRectangleBorder(
                        side: BorderSide(color: colorScheme(context).primary),
                        borderRadius: BorderRadius.circular(30.0),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(AppLocalizations.of(context)!.yesButton,
                            style: textTheme(context).titleSmall?.copyWith(
                                color: colorScheme(context).surface,
                                fontWeight: FontWeight.w600)),
                        CircleAvatar(
                          radius: 15,
                          backgroundColor: colorScheme(context).surface,
                          child: Icon(
                            Icons.arrow_forward,
                            color: colorScheme(context).primary,
                            size: 15.0,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      );
    },
  );
}

void _showLogoutBottomSheet(BuildContext context) {
  final size = MediaQuery.of(context).size;
  showModalBottomSheet(
    context: context,
    backgroundColor: Colors.white,
    builder: (BuildContext context) {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 30),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              AppLocalizations.of(context)!.logoutConfirmation,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SizedBox(
                  width: size.width * 0.4,
                  height: size.height * 0.07,
                  child: ElevatedButton(
                    onPressed: () {
                      context.pop();
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: colorScheme(context).surface,
                      shape: RoundedRectangleBorder(
                        side: BorderSide(color: colorScheme(context).primary),
                        borderRadius: BorderRadius.circular(30.0),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(AppLocalizations.of(context)!.cancelButton,
                            style: textTheme(context).titleSmall?.copyWith(
                                color: colorScheme(context).primary,
                                fontWeight: FontWeight.w600)),
                        SizedBox(
                          width: 13,
                        ),
                        CircleAvatar(
                          radius: 15,
                          backgroundColor: colorScheme(context).primary,
                          child: Icon(
                            Icons.arrow_forward,
                            color: colorScheme(context).surface,
                            size: 15.0,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(
                  width: size.width * 0.48,
                  height: size.height * 0.07,
                  child: ElevatedButton(
                    onPressed: () {
                      context.pushReplacementNamed(AppRoute.signInPage);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: colorScheme(context).primary,
                      shape: RoundedRectangleBorder(
                        side: BorderSide(color: colorScheme(context).primary),
                        borderRadius: BorderRadius.circular(30.0),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(AppLocalizations.of(context)!.yesLogoutButton,
                            style: textTheme(context).titleSmall?.copyWith(
                                color: colorScheme(context).surface,
                                fontWeight: FontWeight.w600)),
                        CircleAvatar(
                          radius: 15,
                          backgroundColor: colorScheme(context).surface,
                          child: Icon(
                            Icons.arrow_forward,
                            color: colorScheme(context).primary,
                            size: 15.0,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      );
    },
  );
}

class SettingsOption extends StatelessWidget {
  final String imagesvg;
  final String title;
  final Widget trailing;

  const SettingsOption({
    required this.imagesvg,
    required this.title,
    required this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10.0),
      child: Container(
        height: 60,
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 10.0),
        decoration: BoxDecoration(
          color: colorScheme(context).surface,
          border: Border.all(
              color: colorScheme(context).onSurface.withOpacity(0.15)),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          children: [
            CircleAvatar(
              radius: 20,
              backgroundColor: colorScheme(context).onSurface.withOpacity(0.2),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SvgPicture.asset(
                    imagesvg,
                    height: 14,
                    width: 14,
                    color: colorScheme(context).onSurface,
                  ),
                ],
              ),
            ),
            SizedBox(width: 15),
            Expanded(
              child: Text(
                title,
                style: textTheme(context).bodyLarge?.copyWith(
                    color: colorScheme(context).onSurface.withOpacity(0.7),
                    fontWeight: FontWeight.w700),
              ),
            ),
            trailing,
          ],
        ),
      ),
    );
  }
}
