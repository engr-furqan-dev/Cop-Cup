import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/app_images.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_app_bar.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class NotificationPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: AppLocalizations.of(context)!.notificationTitle,
        onLeadingPressed: () {
          context.pop();
        },
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  AppLocalizations.of(context)!.todayLabel,
                  style: textTheme(context).headlineSmall?.copyWith(
                      color: colorScheme(context).onSurface,
                      fontWeight: FontWeight.w500),
                ),
              ),
              SizedBox(
                height: 10,
              ),
              NotificationTile(
                imagesvg: AppIcons.bookMarkIcon,
                title: "30% Special Discount",
                subtitle: 'Special Discount valid today',
              ),
              SizedBox(
                height: 10,
              ),
              NotificationTile(
                imagesvg: AppIcons.lockIcon,
                title: "Password Updated",
                subtitle: 'Your password Updated successfuly',
              ),
              SizedBox(
                height: 10,
              ),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  AppLocalizations.of(context)!.yesterdayLabel,
                  style: textTheme(context).headlineSmall?.copyWith(
                      color: colorScheme(context).onSurface,
                      fontWeight: FontWeight.w500),
                ),
              ),
              SizedBox(
                height: 10,
              ),
              GestureDetector(
                onTap: () {},
                child: NotificationTile(
                  imagesvg: AppIcons.recipientIcon,
                  title: "Account Setup Successfully",
                  subtitle: 'Account has been set',
                ),
              ),
              SizedBox(
                height: 10,
              ),
              NotificationTile(
                imagesvg: AppIcons.profileInActiveIcon,
                title: "Debit Card Added Successfully",
                subtitle: 'Card has been added successfully',
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class NotificationTile extends StatelessWidget {
  final String imagesvg;
  final String title;
  final String subtitle;

  const NotificationTile({
    required this.imagesvg,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10.0),
      child: Container(
        height: 86,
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
              radius: 25,
              backgroundColor: colorScheme(context).primary,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SvgPicture.asset(
                    imagesvg,
                    height: 18,
                    width: 18,
                    color: colorScheme(context).surface,
                  ),
                ],
              ),
            ),
            SizedBox(width: 15),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: textTheme(context).titleSmall?.copyWith(
                      color: colorScheme(context).onSurface,
                      fontWeight: FontWeight.w500),
                ),
                Text(
                  subtitle,
                  style: textTheme(context).labelSmall?.copyWith(
                      color: colorScheme(context).onSurface.withOpacity(0.4),
                      fontWeight: FontWeight.w500),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
