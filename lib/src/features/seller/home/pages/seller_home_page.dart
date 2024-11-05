import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/app_colors.dart';
import 'package:flutter_application_copcup/src/common/constants/app_images.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_container.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_switch.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_textfield.dart';
import 'package:flutter_application_copcup/src/features/seller/home/provider/seller_home_provider.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';

class SellerHomePage extends StatelessWidget {
  const SellerHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    var m = MediaQuery.of(context).size;
    return Scaffold(
      body: Column(
        children: [
          Stack(
            alignment: Alignment.bottomCenter,
            children: [
              SizedBox(
                height: m.height * 0.37,
                child: Column(
                  children: [
                    Container(
                      height: m.height * 0.34,
                      width: double.infinity,
                      decoration: BoxDecoration(
                          color: colorScheme(context).secondary,
                          borderRadius: BorderRadius.vertical(
                              bottom: Radius.circular(50))),
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                            horizontal: 15.0, vertical: 10),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(
                              height: 10,
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                Container(
                                  height: 40,
                                  width: 40,
                                  child: Center(
                                      child:
                                          SvgPicture.asset(AppIcons.bellIcon)),
                                  decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      border: Border.all(
                                          color: colorScheme(context).surface,
                                          width: 2)),
                                ),
                                SizedBox(
                                  width: 8,
                                ),
                                Container(
                                  height: 40,
                                  width: 40,
                                  child: Center(
                                      child: Image.asset(AppImages.sellerUser)),
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                  ),
                                )
                              ],
                            ),
                            Padding(
                              padding:
                                  const EdgeInsets.symmetric(vertical: 8.0),
                              child: Text(
                                'Hey Sayef!',
                                style: textTheme(context).titleMedium?.copyWith(
                                    color: colorScheme(context).surface),
                              ),
                            ),
                            Text(
                              'What you wanna \nto do as Seller?',
                              style: textTheme(context).headlineLarge?.copyWith(
                                  color: colorScheme(context).surface,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 30),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.0),
                child: CustomContainer(
                  boxShadow: [
                    BoxShadow(
                        color: colorScheme(context).onSurface.withOpacity(.10),
                        offset: Offset(0, 3),
                        blurRadius: 12)
                  ],
                  child: CustomTextFormField(
                    fillColor: colorScheme(context).surface,
                    borderRadius: 15,
                    hint: 'Search for..',
                    hintColor: AppColor.appGreyColor.withOpacity(.5),
                    prefixIcon: Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: SvgPicture.asset(AppIcons.searchIcon),
                    ),
                    suffixIcon: SizedBox(
                      width: 55,
                      height: 40,
                      child: Center(
                        child: CustomContainer(
                          height: 39,
                          width: 39,
                          borderRadius: 10,
                          color: colorScheme(context).secondary,
                          child: Center(
                              child: SvgPicture.asset(
                            AppIcons.moreIcon,
                            height: 22,
                          )),
                        ),
                      ),
                    ),
                    contentPadding: EdgeInsets.symmetric(vertical: 20),
                  ),
                ),
              )
            ],
          ),
          SizedBox(
            height: 30,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: CustomContainer(
              height: 53,
              color: colorScheme(context).surface,
              borderColor: AppColor.appGreyColor.withOpacity(.2),
              borderRadius: 9,
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 0.0),
                child: Row(
                  children: [
                    Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: 8.0,
                      ),
                      child: Text(
                        'Switch to Responsible Mode',
                        style: textTheme(context).bodySmall?.copyWith(
                            color: AppColor.appGreyColor.withOpacity(.8),
                            fontSize: 12,
                            fontWeight: FontWeight.w600),
                      ),
                    ),
                    Spacer(),
                    Consumer<SellerHomeProvider>(
                        builder: (context, value, child) => CustomSwitch(
                              value: value.switchToggle,
                              onChanged: (p0) {
                                value.updateSwitchStatus();
                              },
                            ))
                  ],
                ),
              ),
            ),
          ),
          SizedBox(
            height: 10,
          ),
          Row(
            children: [
              CustomContainer(
                height: 144,
                borderRadius: 8,
                width: 148,
                color: AppColor.aliceBlueColor,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      '10',
                      style: textTheme(context).displaySmall?.copyWith(
                          color: colorScheme(context).onSurface,
                          fontWeight: FontWeight.w700),
                    ),
                    Text(
                      'Orders Taken',
                      style: textTheme(context).displaySmall?.copyWith(
                            color: AppColor.appGreyColor
                                .withOpacity(.6), //Color(0xff97919B),
                            fontWeight: FontWeight.w700,
                            fontSize: 16,
                          ),
                    ),
                    Text(
                      'by me',
                      style: textTheme(context).displaySmall?.copyWith(
                          color: AppColor.appGreyColor.withOpacity(.6),
                          fontWeight: FontWeight.w400,
                          fontSize: 16),
                    ),
                  ],
                ),
              )
            ],
          )
        ],
      ),
    );
  }
}
