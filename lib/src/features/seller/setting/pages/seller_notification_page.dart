import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/app_colors.dart';
import 'package:flutter_application_copcup/src/common/constants/app_images.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_app_bar.dart';
import 'package:flutter_application_copcup/src/features/seller/setting/widget/notification_card.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class SellerNotificationPage extends StatelessWidget {
  const SellerNotificationPage({super.key});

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
        padding: const EdgeInsets.symmetric(horizontal: 15.0),
        child: Column(
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                AppLocalizations.of(context)!.todayLabel,
                style: textTheme(context)
                    .titleMedium
                    ?.copyWith(color: colorScheme(context).onSurface),
              ),
            ),
            SizedBox(
              height: 10,
            ),
            NotificationCard(
                iconImage: AppIcons.sellerDiscount,
                title: '30% Special Discount',
                subTitle: 'Special Discount valid today'),
            SizedBox(
              height: 15,
            ),
            NotificationCard(
                iconImage: AppIcons.lockIcon,
                title: 'Password Updated',
                subTitle: 'Your password Updated successfuly'),
            SizedBox(
              height: 10,
            ),
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                AppLocalizations.of(context)!.yesterdayLabel,
                style: textTheme(context)
                    .titleMedium
                    ?.copyWith(color: colorScheme(context).onSurface),
              ),
            ),
            SizedBox(
              height: 10,
            ),
            NotificationCard(
                imageSize: 25,
                iconImage: AppIcons.sellerSetup,
                title: 'Account Setup Successfully',
                subTitle: 'Account has been set'),
            SizedBox(
              height: 10,
            ),
            NotificationCard(
                imageSize: 25,
                iconImage: AppIcons.sellerNotificationProfile,
                title: 'Debit Card Added Successfully',
                subTitle: 'Card has been added successfully'),
          ],
        ),
      ),
    );
  }
}
