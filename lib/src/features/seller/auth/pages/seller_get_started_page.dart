import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/app_colors.dart';
import 'package:flutter_application_copcup/src/common/constants/app_images.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_buton.dart';
import 'package:flutter_application_copcup/src/features/seller/auth/seller_provider.dart';
import 'package:flutter_application_copcup/src/routes/go_router.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class SellerGetStartedPage extends StatelessWidget {
  const SellerGetStartedPage({super.key});

  @override
  Widget build(BuildContext context) {
    // final provider = Provider.of<SellerProvider>(context, listen: false);
    var m = MediaQuery.of(context).size;
    return Scaffold(
      body: Center(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(
              height: 60,
            ),
            SvgPicture.asset(
              AppIcons.sellerCopCapIcon,
              height: 72,
            ),
            SizedBox(
              height: 10,
            ),
            Text(
              'Let’s Get Started',
              style: textTheme(context).headlineMedium!.copyWith(
                  color: AppColor.naviBlueColor, fontWeight: FontWeight.w600),
            ),
            Text(
              'Please Select Your Role!',
              style: textTheme(context).bodySmall!.copyWith(
                  color: AppColor.appGreyColor, fontWeight: FontWeight.w500),
            ),
            SizedBox(
              height: 30,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: List.generate(2, (index) {
                return Consumer<SellerAuthProvider>(
                  builder: (context, value, child) {
                    return GestureDetector(
                      onTap: () {
                        value.selectedRolesUpdate(index);
                        log(value.selectedRole.toString());
                      },
                      child: GestureDetector(
                        onTap: () {
                          value.selectedRolesUpdate(index);
                        },
                        child: Container(
                          height: 140,
                          width: 144,
                          decoration: BoxDecoration(
                            color: value.selectedRole == index
                                ? colorScheme(context).primary
                                : AppColor.rolESelectionColor,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Image.asset(
                                index == 0
                                    ? AppImages.userImage
                                    : AppImages.professionalImage,
                                height: 80,
                                width: 80,
                              ),
                              SizedBox(
                                height: 10,
                              ),
                              Text(
                                index == 0 ? 'User' : 'Professional',
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyLarge
                                    ?.copyWith(
                                      color: value.selectedRole == index
                                          ? colorScheme(context).onPrimary
                                          : colorScheme(context).onSurface,
                                      fontWeight: FontWeight.w500,
                                    ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                );
              }),
            ),
            Spacer(),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 10.0),
              child: CustomButton(
                  iconColor: colorScheme(context).secondary,
                  arrowCircleColor: colorScheme(context).secondary,
                  text: 'Next',
                  backgroundColor: colorScheme(context).secondary,
                  onPressed: () {
                    context.pushNamed(AppRoute.sellerSignIn);
                    // Navigator.push(
                    //     context,
                    //     MaterialPageRoute(
                    //       builder: (context) => SellerSignInPage(),
                    //     ));
                  }),
            ),
            SizedBox(
              height: 20,
            )
          ],
        ),
      ),
    );
  }
}
