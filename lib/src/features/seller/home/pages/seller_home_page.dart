import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/app_colors.dart';
import 'package:flutter_application_copcup/src/common/constants/app_images.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_buton.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_container.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_switch.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_textfield.dart';
import 'package:flutter_application_copcup/src/features/get_started/pages/choose_language_page.dart';
import 'package:flutter_application_copcup/src/features/seller/home/model/seller_food_model.dart';
import 'package:flutter_application_copcup/src/features/seller/home/provider/seller_home_provider.dart';
import 'package:flutter_application_copcup/src/routes/go_router.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class SellerHomePage extends StatelessWidget {
  SellerHomePage({super.key});

  @override
  List<String> itemList = ['items', 'Quantity', 'price/Item', 'Total'];
  Widget build(BuildContext context) {
    final provider = Provider.of<SellerHomeProvider>(context);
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
                                  GestureDetector(
                                    onTap: () {
                                      context.pushNamed(
                                          AppRoute.sellerNotificationPage);
                                    },
                                    child: Container(
                                      height: 40,
                                      width: 40,
                                      child: Center(
                                          child: SvgPicture.asset(
                                              AppIcons.bellIcon)),
                                      decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          border: Border.all(
                                              color:
                                                  colorScheme(context).surface,
                                              width: 2)),
                                    ),
                                  ),
                                  SizedBox(
                                    width: 8,
                                  ),
                                  GestureDetector(
                                    onTap: () {
                                      context.pushNamed(
                                          AppRoute.sellerProfilePage);
                                    },
                                    child: Container(
                                      height: 40,
                                      width: 40,
                                      child: Center(
                                          child: Image.asset(
                                              AppImages.sellerUser)),
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                  )
                                ],
                              ),
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                    vertical: 10.0, horizontal: 8),
                                child: Text(
                                  'Hey Sayef!',
                                  style: textTheme(context)
                                      .titleMedium
                                      ?.copyWith(
                                          color: colorScheme(context).surface),
                                ),
                              ),
                              Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 8.0),
                                child: Text(
                                  'What you wanna \nto do as Seller?',
                                  style: textTheme(context)
                                      .headlineLarge
                                      ?.copyWith(
                                        color: colorScheme(context).surface,
                                        fontWeight: FontWeight.w600,
                                        fontSize: 28,
                                      ),
                                ),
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
                            child: Consumer<SellerHomeProvider>(
                              builder: (context, value, child) =>
                                  CustomContainer(
                                height: value.finishOrder == true
                                    ? m.height * 0.68
                                    : value.acceptOrder == true
                                        ? m.height * 0.6
                                        : m.height * 0.68,
                                width: m.width * 0.9,
                                borderRadius: 24,
                                color: colorScheme(context).surface,
                                child: Padding(
                                  padding:
                                      EdgeInsets.symmetric(horizontal: 15.0),
                                  child: Column(
                                    children: [
                                      SizedBox(
                                        height: 10,
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 15.0),
                                        child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Text(
                                                'Customer',
                                                style: textTheme(context)
                                                    .bodyLarge
                                                    ?.copyWith(
                                                        fontWeight:
                                                            FontWeight.w700),
                                              ),
                                              GestureDetector(
                                                onTap: () {
                                                  Navigator.pop(context);
                                                },
                                                child: Image.asset(
                                                  AppImages.cancleImage,
                                                  height: 25,
                                                  color: colorScheme(context)
                                                      .onSurface,
                                                ),
                                              )
                                            ]),
                                      ),
                                      SizedBox(
                                        height: 10,
                                      ),
                                      Row(children: [
                                        SizedBox(
                                          width: 8,
                                        ),
                                        Container(
                                          height: 45,
                                          width: 43,
                                          decoration: BoxDecoration(
                                              shape: BoxShape.circle,
                                              image: DecorationImage(
                                                  image: AssetImage(AppImages
                                                      .customerImage))),
                                        ),
                                        SizedBox(
                                          width: 8,
                                        ),
                                        Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              'john Doe',
                                              style: textTheme(context)
                                                  .bodyMedium
                                                  ?.copyWith(
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FontWeight.w700,
                                                      color: AppColor
                                                          .darkGreyColor),
                                            ),
                                            Text(
                                              'contact: 123,123,123',
                                              style: textTheme(context)
                                                  .bodyMedium
                                                  ?.copyWith(
                                                      letterSpacing: 0.0,
                                                      fontSize: 10,
                                                      fontWeight:
                                                          FontWeight.w400,
                                                      color: AppColor
                                                          .darkGreyColor
                                                          .withOpacity(.5)),
                                            ),
                                            Text(
                                              'Address: 123Main street',
                                              style: textTheme(context)
                                                  .bodyMedium
                                                  ?.copyWith(
                                                      fontSize: 10,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FontWeight.w400,
                                                      color: AppColor
                                                          .darkGreyColor
                                                          .withOpacity(.5)),
                                            ),
                                          ],
                                        )
                                      ]),
                                      SizedBox(
                                        height: 20,
                                      ),
                                      Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          SizedBox(
                                            width: 15,
                                          ),
                                          CustomContainer(
                                            height: 41,
                                            width: 46,
                                            borderRadius: 2,
                                            image: DecorationImage(
                                                image: AssetImage(
                                                  AppImages.burgerImage,
                                                ),
                                                fit: BoxFit.cover),
                                          ),
                                          SizedBox(
                                            width: 10,
                                          ),
                                          Text(
                                            'Burger',
                                            style: textTheme(context)
                                                .bodySmall
                                                ?.copyWith(
                                                    color: colorScheme(context)
                                                        .onSurface,
                                                    fontSize: 16,
                                                    fontWeight:
                                                        FontWeight.w600),
                                          )
                                        ],
                                      ),
                                      SizedBox(
                                        height: 5,
                                      ),
                                      Align(
                                        alignment: Alignment.centerLeft,
                                        child: Padding(
                                          padding:
                                              const EdgeInsets.only(left: 15.0),
                                          child: Text(
                                            'Items:',
                                            style: textTheme(context)
                                                .titleSmall
                                                ?.copyWith(
                                                    color: colorScheme(context)
                                                        .onSurface
                                                        .withOpacity(.8),
                                                    fontWeight:
                                                        FontWeight.w600),
                                          ),
                                        ),
                                      ),
                                      Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceAround,
                                        children: List.generate(itemList.length,
                                            (index) {
                                          return SizedBox(
                                            width: m.width / 6,
                                            child: Center(
                                              child: Text(
                                                itemList[index],
                                                textAlign: TextAlign.center,
                                                style: textTheme(context)
                                                    .bodySmall
                                                    ?.copyWith(
                                                        letterSpacing: 0.1,
                                                        fontWeight:
                                                            FontWeight.w600),
                                              ),
                                            ),
                                          );
                                        }),
                                      ),
                                      SizedBox(
                                        height: 10,
                                      ),
                                      Padding(
                                        padding: EdgeInsets.symmetric(
                                          horizontal: 10.0,
                                        ),
                                        child: Column(
                                            children: List.generate(
                                                customerFoodList.length,
                                                (index) {
                                          return Padding(
                                            padding: const EdgeInsets.symmetric(
                                                vertical: 5.0),
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                SizedBox(
                                                  width: m.width / 6,
                                                  child: Padding(
                                                    padding: EdgeInsets.only(
                                                        left: 10.0),
                                                    child: Text(
                                                      customerFoodList[index]
                                                          .itmes,
                                                      textAlign:
                                                          TextAlign.start,
                                                      style: textTheme(context)
                                                          .bodySmall
                                                          ?.copyWith(
                                                              color: colorScheme(
                                                                      context)
                                                                  .onSurface,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w300),
                                                    ),
                                                  ),
                                                ),
                                                SizedBox(
                                                  width: m.width / 6,
                                                  child: Padding(
                                                    padding: EdgeInsets.only(
                                                        right: 5.0),
                                                    child: Center(
                                                      child: Text(
                                                        customerFoodList[index]
                                                            .quantity,
                                                        style: textTheme(
                                                                context)
                                                            .bodySmall
                                                            ?.copyWith(
                                                                color: colorScheme(
                                                                        context)
                                                                    .onSurface,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w300),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                                SizedBox(
                                                  width: m.width / 6,
                                                  child: Center(
                                                    child: Text(
                                                      '\$${customerFoodList[index].priceItem}',
                                                      style: textTheme(context)
                                                          .bodySmall
                                                          ?.copyWith(
                                                              color: colorScheme(
                                                                      context)
                                                                  .onSurface,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w300),
                                                    ),
                                                  ),
                                                ),
                                                SizedBox(
                                                  width: m.width / 6,
                                                  child: Center(
                                                    child: Text(
                                                      '\$${customerFoodList[index].total}',
                                                      style: textTheme(context)
                                                          .bodySmall
                                                          ?.copyWith(
                                                              color: colorScheme(
                                                                      context)
                                                                  .onSurface,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w300),
                                                    ),
                                                  ),
                                                )
                                              ],
                                            ),
                                          );
                                        })),
                                      ),
                                      Padding(
                                        padding: EdgeInsets.symmetric(
                                            horizontal: 20.0, vertical: 15),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text(
                                              'Total:',
                                              style: textTheme(context)
                                                  .titleSmall
                                                  ?.copyWith(
                                                      color:
                                                          colorScheme(context)
                                                              .onSurface),
                                            ),
                                            Text(
                                              '\$18.90',
                                              style: textTheme(context)
                                                  .titleSmall
                                                  ?.copyWith(
                                                      color: AppColor.redColor,
                                                      fontSize: 12,
                                                      fontWeight:
                                                          FontWeight.w300),
                                            ),
                                          ],
                                        ),
                                      ),
                                      SizedBox(
                                        height: 25,
                                      ),
                                      value.finishOrder == true
                                          ? CustomButton(
                                              text: 'Order Ready',
                                              onPressed: () {
                                                Navigator.pop(context);
                                              },
                                              textColor:
                                                  colorScheme(context).surface,
                                              backgroundColor:
                                                  colorScheme(context)
                                                      .secondary,
                                              iconColor: colorScheme(context)
                                                  .secondary,
                                            )
                                          : provider.acceptOrder == true
                                              ? CustomButton(
                                                  text: 'Finish Order',
                                                  onPressed: () {
                                                    provider
                                                        .finishOrderTrue(true);
                                                  },
                                                  textColor:
                                                      colorScheme(context)
                                                          .surface,
                                                  backgroundColor:
                                                      colorScheme(context)
                                                          .secondary,
                                                  iconColor:
                                                      colorScheme(context)
                                                          .secondary,
                                                )
                                              : CustomButton(
                                                  text: 'Accept Order',
                                                  onPressed: () {
                                                    provider
                                                        .acceptOrdertrue(true);
                                                  },
                                                  textColor:
                                                      colorScheme(context)
                                                          .surface,
                                                  backgroundColor:
                                                      colorScheme(context)
                                                          .secondary,
                                                  iconColor:
                                                      colorScheme(context)
                                                          .secondary,
                                                ),
                                      SizedBox(
                                        height: 10,
                                      ),
                                      provider.finishOrder == true
                                          ? CustomButton(
                                              boxShadow: [
                                                BoxShadow(
                                                    color: colorScheme(context)
                                                        .surface)
                                              ],
                                              text: 'Cancel the Order',
                                              onPressed: () {
                                                value.acceptOrdertrue(false);
                                                value.finishOrderTrue(false);
                                                Navigator.pop(context);
                                                log('back');
                                              },
                                              borderColor: colorScheme(context)
                                                  .secondary,
                                              textColor: colorScheme(context)
                                                  .secondary,
                                              arrowCircleColor:
                                                  colorScheme(context)
                                                      .secondary,
                                              backgroundColor:
                                                  colorScheme(context).surface,
                                              iconColor:
                                                  colorScheme(context).surface,
                                            )
                                          : provider.acceptOrder == true
                                              ? SizedBox()
                                              : CustomButton(
                                                  boxShadow: [
                                                    BoxShadow(
                                                        color:
                                                            colorScheme(context)
                                                                .surface)
                                                  ],
                                                  text: 'Decline Order',
                                                  onPressed: () {
                                                    Navigator.pop(context);
                                                  },
                                                  borderColor:
                                                      colorScheme(context)
                                                          .secondary,
                                                  textColor:
                                                      colorScheme(context)
                                                          .secondary,
                                                  arrowCircleColor:
                                                      colorScheme(context)
                                                          .secondary,
                                                  backgroundColor:
                                                      colorScheme(context)
                                                          .surface,
                                                  iconColor:
                                                      colorScheme(context)
                                                          .surface,
                                                ),
                                      SizedBox(
                                        height: 20,
                                      ),
                                    ],
                                  ),
                                ),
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
                                        'Cancel',
                                        style: textTheme(context)
                                            .bodyMedium
                                            ?.copyWith(
                                                color: colorScheme(context)
                                                    .onSurface
                                                    .withOpacity(.5),
                                                fontSize: 13),
                                      ),
                                      CustomContainer(
                                        borderRadius: 50,
                                        color: colorScheme(context).secondary,
                                        padding: EdgeInsets.symmetric(
                                            horizontal: 10, vertical: 1.5),
                                        child: Text('Accept',
                                            style: textTheme(context)
                                                .bodyMedium
                                                ?.copyWith(
                                                    color: colorScheme(context)
                                                        .surface,
                                                    fontSize: 13)),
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
