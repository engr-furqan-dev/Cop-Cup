import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_application_copcup/src/common/constants/app_colors.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_buton.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_container.dart';
import 'package:flutter_application_copcup/src/features/get_started/pages/choose_language_page.dart';

import 'package:flutter_application_copcup/src/features/seller/home/provider/seller_home_provider.dart';
import 'package:go_router/go_router.dart';

import 'package:provider/provider.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class SellerQrPage extends StatelessWidget {
  const SellerQrPage({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<SellerHomeProvider>(context);
    return Scaffold(
        appBar: AppBar(
          leading: GestureDetector(
            onTap: () {
              context.pop();
            },
            child: Icon(
              Icons.arrow_back_outlined,
              size: 25,
            ),
          ),
          automaticallyImplyLeading: false,
        ),
        body: Center(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(
                height: 20,
              ),
              // Text(
              //   AppLocalizations.of(context)!.scanQrTitle,
              //   style: textTheme(context).headlineSmall?.copyWith(
              //       color: colorScheme(context).onSurface,
              //       fontWeight: FontWeight.w600),
              // ),
              CustomContainer(
                borderRadius: 16,
                width: MediaQuery.of(context).size.width - 60,
                padding: EdgeInsets.symmetric(vertical: 10),
                color: AppColor.switchColor.withOpacity(.15),
                child: Column(
                  children: [
                    Text(
                      'Scan QR Code',
                      style: textTheme(context).headlineMedium?.copyWith(
                          color: colorScheme(context).onSurface,
                          fontWeight: FontWeight.w600),
                    ),
                    SizedBox(
                      height: 5,
                    ),
                    Text(
                      'The QR code will be automatically detected \nwhen you position it between the guide lines',
                      textAlign: TextAlign.center,
                      style: textTheme(context).bodySmall?.copyWith(
                            fontSize: 10,
                            color:
                                colorScheme(context).onSurface.withOpacity(.50),
                          ),
                    )
                  ],
                ),
              ),
              SizedBox(height: 8),
              // Text(
              //   AppLocalizations.of(context)!.scanQrSubtitle,
              //   textAlign: TextAlign.center,
              //   style: textTheme(context).headlineSmall?.copyWith(
              //         color: colorScheme(context).onSurface.withOpacity(.5),
              //         fontWeight: FontWeight.w400,
              //         fontSize: 11,
              //       ),
              // ),
              SizedBox(
                height: 40,
              ),
              QrImageView(
                data: 'data',
                size: 250,
              ),
              SizedBox(
                height: 35,
              ),

              CustomContainer(
                borderRadius: 100,
                color: colorScheme(context).secondary,
                padding: EdgeInsets.symmetric(vertical: 12),
                width: MediaQuery.of(context).size.width - 50,
                child: Center(
                  child: Text(
                    'Scan',
                    style: textTheme(context).bodyMedium?.copyWith(
                        color: colorScheme(context).surface,
                        fontSize: 18,
                        fontWeight: FontWeight.w600),
                  ),
                ),
              )
            ],
          ),
        ));
  }
}
