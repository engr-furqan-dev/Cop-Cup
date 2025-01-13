import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_application_copcup/src/core/api_end_points.dart';
import 'package:flutter_application_copcup/src/features/user/profile/provider/user_data_provider.dart';
import 'package:flutter_svg/svg.dart';

import 'package:provider/provider.dart';

import '../../../common/widgets/custom_container.dart';

class UserQrScanPage extends StatefulWidget {
  const UserQrScanPage({super.key});

  @override
  UserQrScanPageState createState() => UserQrScanPageState();
}

class UserQrScanPageState extends State<UserQrScanPage> {
  final UserDataProvider userdataprovider = UserDataProvider();

  // @override
  // void initState() {
  //   super.initState();

  //   final user = Provider.of<UserDataProvider>(context, listen: false).user;

  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: PreferredSize(
          preferredSize: Size.fromHeight(60),
          child: AppBar(
            centerTitle: true,
            title: Text(
              "Qr Code",
              style: textTheme(context).headlineMedium?.copyWith(
                  color: colorScheme(context).onSurface,
                  fontWeight: FontWeight.w700),
            ),
            automaticallyImplyLeading: false,
          ),
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(
                height: 80,
              ),
              Consumer<UserDataProvider>(builder: (context, provider, child) {
                if (provider.isUserLoading) {
                  return Center(
                    child: CircularProgressIndicator(),
                  );
                }

                final user = provider.user;
                log('Qr Code Path----------${user?.qrcode}');
                return SvgPicture.network(
                  Uri.parse(ApiEndpoints.baseImageUrl)
                      .resolve(user!.qrcode.toString())
                      .toString(),
                  height: 230,
                  width: 190,
                  placeholderBuilder: (BuildContext context) =>
                      CircularProgressIndicator(),
                  fit: BoxFit.contain,
                );
              }),
              SizedBox(
                height: 40,
              ),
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
                      color: colorScheme(context).onSurface.withOpacity(.50),
                    ),
              ),
              SizedBox(
                height: 35,
              ),
              // CustomContainer(
              //   borderRadius: 100,
              //   color: colorScheme(context).primary,
              //   padding: EdgeInsets.symmetric(vertical: 16),
              //   width: MediaQuery.of(context).size.width - 50,
              //   child: Center(
              //     child: Text(
              //       'Scan',
              //       style: textTheme(context).bodyMedium?.copyWith(
              //           color: colorScheme(context).surface,
              //           fontSize: 18,
              //           fontWeight: FontWeight.w600),
              //     ),
              //   ),
              // )
            ],
          ),
        ));
  }
}
