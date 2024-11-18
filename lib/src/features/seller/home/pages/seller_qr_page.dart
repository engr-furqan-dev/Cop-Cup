import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';

import 'package:flutter_application_copcup/src/features/seller/home/provider/seller_home_provider.dart';

import 'package:provider/provider.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class SellerQrPage extends StatelessWidget {
  const SellerQrPage({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<SellerHomeProvider>(context);
    return Scaffold(
        // appBar: CustomAppBar(
        //   title: '',
        //   onLeadingPressed: () {
        //     SystemNavigator.pop();
        //   },
        // ),
        body: Center(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(
            height: 90,
          ),
          Text(
            AppLocalizations.of(context)!.scanQrTitle,
            style: textTheme(context).headlineSmall?.copyWith(
                color: colorScheme(context).onSurface,
                fontWeight: FontWeight.w600),
          ),
          SizedBox(height: 8),
          Text(
            AppLocalizations.of(context)!.scanQrSubtitle,
            textAlign: TextAlign.center,
            style: textTheme(context).headlineSmall?.copyWith(
                  color: colorScheme(context).onSurface.withOpacity(.5),
                  fontWeight: FontWeight.w400,
                  fontSize: 11,
                ),
          ),
          SizedBox(
            height: 80,
          ),
          QrImageView(
            data: 'data',
            size: 250,
          )
        ],
      ),
    ));
  }
}
