import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/app_colors.dart';
import 'package:flutter_application_copcup/src/common/constants/app_images.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_buton.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_container.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_switch.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_textfield.dart';
import 'package:flutter_application_copcup/src/features/seller/home/model/seller_food_model.dart';
import 'package:flutter_application_copcup/src/features/seller/home/provider/seller_home_provider.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';

class SellerHomePage extends StatelessWidget {
  const SellerHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    var m = MediaQuery.of(context).size;
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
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
                                        child: SvgPicture.asset(
                                            AppIcons.bellIcon)),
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
                                        child:
                                            Image.asset(AppImages.sellerUser)),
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
                                  style: textTheme(context)
                                      .titleMedium
                                      ?.copyWith(
                                          color: colorScheme(context).surface),
                                ),
                              ),
                              Text(
                                'What you wanna \nto do as Seller?',
                                style: textTheme(context)
                                    .headlineLarge
                                    ?.copyWith(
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
                          color:
                              colorScheme(context).onSurface.withOpacity(.10),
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
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.0),
              child: Row(
                children: [
                  CustomContainer(
                    height: 144,
                    borderRadius: 8,
                    padding: EdgeInsets.symmetric(horizontal: 8),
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
                  ),
                  SizedBox(
                    width: 8,
                  ),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      CustomContainer(
                          height: 67,
                          width: m.width * 0.53,
                          borderRadius: 8,
                          color: AppColor.lightGreenColor,
                          child: Padding(
                            padding: const EdgeInsets.only(left: 12.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  '5+',
                                  style: textTheme(context)
                                      .titleLarge
                                      ?.copyWith(
                                        color: colorScheme(context).onSurface,
                                        fontWeight: FontWeight.w700,
                                      ),
                                ),
                                RichText(
                                    text: TextSpan(children: [
                                  TextSpan(
                                    text: 'Orders Taken',
                                    style:
                                        textTheme(context).titleLarge?.copyWith(
                                              color: AppColor.appGreyColor
                                                  .withOpacity(.6),
                                              fontWeight: FontWeight.w700,
                                              fontSize: 14,
                                            ),
                                  ),
                                  TextSpan(
                                    text: ' by someone',
                                    style:
                                        textTheme(context).titleLarge?.copyWith(
                                              color: AppColor.appGreyColor
                                                  .withOpacity(.6),
                                              fontWeight: FontWeight.w400,
                                              fontSize: 14,
                                            ),
                                  ),
                                ])),
                              ],
                            ),
                          )),
                      SizedBox(
                        height: 8,
                      ),
                      CustomContainer(
                          height: 67,
                          // padding: EdgeInsets.symmetric(horizontal: 10),
                          width: m.width * 0.53,
                          borderRadius: 8,
                          color: AppColor.peachColor.withOpacity(.4),
                          child: Padding(
                            padding: const EdgeInsets.only(left: 12.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  '6+',
                                  style: textTheme(context)
                                      .titleLarge
                                      ?.copyWith(
                                        color: colorScheme(context).onSurface,
                                        fontWeight: FontWeight.w700,
                                      ),
                                ),
                                Text(
                                  'Orders on Waiting',
                                  style:
                                      textTheme(context).titleLarge?.copyWith(
                                            color: AppColor.appGreyColor
                                                .withOpacity(.6),
                                            fontWeight: FontWeight.w700,
                                            fontSize: 14,
                                          ),
                                )
                              ],
                            ),
                          ))
                    ],
                  )
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.0, vertical: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Pending Orders',
                    style: textTheme(context).titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: AppColor.naviBlueColor,
                        fontSize: 16),
                  ),
                  CustomContainer(
                    height: 30,
                    // width: 180,
                    padding: EdgeInsets.symmetric(horizontal: 5),
                    borderColor: AppColor.appGreyColor.withOpacity(.6),
                    borderRadius: 100,
                    child: Row(
                      children: [
                        Text(
                          'Store by: Oldest to Nearest',
                          style: textTheme(context).bodySmall?.copyWith(
                              letterSpacing: 0,
                              fontSize: 11,
                              color: AppColor.appGreyColor.withOpacity(.6)),
                        ),
                        Icon(
                          Icons.keyboard_arrow_down_outlined,
                          color: AppColor.appGreyColor.withOpacity(.6),
                        )
                      ],
                    ),
                  )
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.0),
              child: Container(
                  height: 250,
                  child: GridView.builder(
                    itemCount: foodList.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      // mainAxisExtent: m.height * 0.285,
                      childAspectRatio: .68,
                      crossAxisSpacing: 10,
                    ),
                    itemBuilder: (context, index) => CustomContainer(
                      onTap: () {
                        showDialog(
                          context: context,
                          builder: (context) => Center(
                            child: CustomContainer(
                              height: m.height * 0.7,
                              width: m.width * 0.9,
                              borderRadius: 24,
                              color: colorScheme(context).surface,
                              child: Column(
                                children: [],
                              ),
                            ),
                          ),
                        );
                      },
                      height: 235,
                      color: colorScheme(context).surface,
                      boxShadow: [
                        BoxShadow(
                            color:
                                colorScheme(context).onSurface.withOpacity(.25),
                            offset: Offset(0, 1),
                            blurRadius: 2)
                      ],
                      width: 235,
                      borderColor: AppColor.appGreyColor.withOpacity(.02),
                      borderRadius: 24,
                      child: Column(
                        children: [
                          ClipRRect(
                            borderRadius:
                                BorderRadius.vertical(top: Radius.circular(24)),
                            child: Image.asset(
                              AppImages.burgerImage,
                              height: 137,
                              fit: BoxFit.cover,
                            ),
                          ),
                          CustomContainer(
                            padding: EdgeInsets.symmetric(
                                vertical: 5, horizontal: 8),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Zinger Burger',
                                  style: textTheme(context)
                                      .bodyMedium
                                      ?.copyWith(
                                          color: colorScheme(context).onSurface,
                                          fontWeight: FontWeight.w600),
                                ),
                                Text(
                                  '123 Club street,Downtown',
                                  style: textTheme(context)
                                      .bodyMedium
                                      ?.copyWith(
                                          color: colorScheme(context)
                                              .onSurface
                                              .withOpacity(.5),
                                          fontWeight: FontWeight.w700,
                                          fontSize: 10),
                                ),
                                SizedBox(height: 10),
                                Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        'Cancle',
                                        style: textTheme(context)
                                            .bodyMedium
                                            ?.copyWith(
                                                color: colorScheme(context)
                                                    .onSurface
                                                    .withOpacity(.5)),
                                      ),
                                      CustomContainer(
                                        borderRadius: 50,
                                        color: colorScheme(context).secondary,
                                        padding: EdgeInsets.symmetric(
                                            horizontal: 10, vertical: 2),
                                        child: Text('Accept',
                                            style: textTheme(context)
                                                .bodyMedium
                                                ?.copyWith(
                                                    color: colorScheme(context)
                                                        .surface)),
                                      )
                                    ])
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  )),
            )
          ],
        ),
      ),
    );
  }
}
