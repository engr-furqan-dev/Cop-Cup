import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/app_colors.dart';
import 'package:flutter_application_copcup/src/common/constants/app_images.dart';

import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_app_bar.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_buton.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_container.dart';
import 'package:flutter_application_copcup/src/features/seller/home/provider/seller_home_provider.dart';
import 'package:flutter_application_copcup/src/features/seller/seller_order/widget/seller_review_bottomSheet.dart';

import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../home/model/seller_food_model.dart';

class SellerAllOrderPage extends StatefulWidget {
  const SellerAllOrderPage({super.key});

  @override
  State<SellerAllOrderPage> createState() => _SellerAllOrderPageState();
}

class _SellerAllOrderPageState extends State<SellerAllOrderPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  List<String> itemList = ['items', 'Quantity', 'price/Item', 'Total'];
  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // ignore: unused_local_variable
    final size = MediaQuery.of(context).size;

    return Scaffold(
      appBar: CustomAppBar(
        title: "My Order",
        onLeadingPressed: () {
          context.pop();
        },
      ),
      body: Padding(
        padding: const EdgeInsets.all(13.0),
        child: Column(
          children: [
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(25),
                  color: colorScheme(context).onSurface.withOpacity(0.1)),
              child: Padding(
                padding: const EdgeInsets.only(top: 5, bottom: 5, left: 3),
                child: TabBar(
                  dividerColor: Colors.transparent,
                  controller: _tabController,
                  unselectedLabelColor: colorScheme(context).onSurface,
                  labelColor: Colors.white,
                  indicatorSize: TabBarIndicatorSize.tab,
                  indicator: BoxDecoration(
                    color: colorScheme(context).secondary,
                    borderRadius: BorderRadius.circular(25),
                  ),
                  tabs: const [
                    Tab(text: "All Orders"),
                    Tab(text: "Completed"),
                    Tab(text: "Cancelled"),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  ListView.builder(
                      itemCount: 3,
                      itemBuilder: (context, index) {
                        return GestureDetector(
                          onTap: () {
                            showDialog(
                              context: context,
                              builder: (context) => Center(
                                child: Consumer<SellerHomeProvider>(
                                  builder: (context, value, child) =>
                                      CustomContainer(
                                    height: value.finishOrder == true
                                        ? size.height * 0.7
                                        : value.acceptOrder == true
                                            ? size.height * 0.7
                                            : size.height * 0.68,
                                    width: size.width * 0.9,
                                    borderRadius: 24,
                                    color: colorScheme(context).surface,
                                    child: Padding(
                                      padding: EdgeInsets.symmetric(
                                          horizontal: 15.0),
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
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  Text(
                                                    'Customer',
                                                    style: textTheme(context)
                                                        .bodyLarge
                                                        ?.copyWith(
                                                            fontWeight:
                                                                FontWeight
                                                                    .w700),
                                                  ),
                                                  GestureDetector(
                                                    onTap: () {
                                                      Navigator.pop(context);
                                                    },
                                                    child: Image.asset(
                                                      AppImages.cancleImage,
                                                      height: 25,
                                                      color:
                                                          colorScheme(context)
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
                                                      image: AssetImage(
                                                          AppImages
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
                                                        color:
                                                            colorScheme(context)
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
                                              padding: const EdgeInsets.only(
                                                  left: 15.0),
                                              child: Text(
                                                'Items:',
                                                style: textTheme(context)
                                                    .titleSmall
                                                    ?.copyWith(
                                                        color: colorScheme(
                                                                context)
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
                                            children: List.generate(
                                                itemList.length, (index) {
                                              return SizedBox(
                                                width: size.width / 6,
                                                child: Center(
                                                  child: Text(
                                                    itemList[index],
                                                    textAlign: TextAlign.center,
                                                    style: textTheme(context)
                                                        .bodySmall
                                                        ?.copyWith(
                                                            letterSpacing: 0.1,
                                                            fontWeight:
                                                                FontWeight
                                                                    .w600),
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
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        vertical: 5.0),
                                                child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    SizedBox(
                                                      width: size.width / 6,
                                                      child: Padding(
                                                        padding:
                                                            EdgeInsets.only(
                                                                left: 10.0),
                                                        child: Text(
                                                          customerFoodList[
                                                                  index]
                                                              .itmes,
                                                          textAlign:
                                                              TextAlign.start,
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
                                                    SizedBox(
                                                      width: size.width / 6,
                                                      child: Padding(
                                                        padding:
                                                            EdgeInsets.only(
                                                                right: 5.0),
                                                        child: Center(
                                                          child: Text(
                                                            customerFoodList[
                                                                    index]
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
                                                      width: size.width / 6,
                                                      child: Center(
                                                        child: Text(
                                                          '\$${customerFoodList[index].priceItem}',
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
                                                    SizedBox(
                                                      width: size.width / 6,
                                                      child: Center(
                                                        child: Text(
                                                          '\$${customerFoodList[index].total}',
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
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Text(
                                                  'Total:',
                                                  style: textTheme(context)
                                                      .titleSmall
                                                      ?.copyWith(
                                                          color: colorScheme(
                                                                  context)
                                                              .onSurface),
                                                ),
                                                Text(
                                                  '\$18.90',
                                                  style: textTheme(context)
                                                      .titleSmall
                                                      ?.copyWith(
                                                          color:
                                                              AppColor.redColor,
                                                          fontSize: 12,
                                                          fontWeight:
                                                              FontWeight.w300),
                                                ),
                                              ],
                                            ),
                                          ),
                                          SizedBox(
                                            height: 15,
                                          ),
                                          CustomButton(
                                            text: 'Order Ready',
                                            onPressed: () {},
                                            textColor:
                                                colorScheme(context).surface,
                                            backgroundColor:
                                                colorScheme(context).secondary,
                                            iconColor:
                                                colorScheme(context).secondary,
                                          ),
                                          SizedBox(
                                            height: 20,
                                          ),
                                          CustomButton(
                                            boxShadow: [
                                              BoxShadow(
                                                  color: colorScheme(context)
                                                      .surface)
                                            ],
                                            text: 'Cancel the Order',
                                            onPressed: () {
                                              Navigator.pop(context);
                                            },
                                            borderColor:
                                                colorScheme(context).secondary,
                                            textColor:
                                                colorScheme(context).secondary,
                                            arrowCircleColor:
                                                colorScheme(context).secondary,
                                            backgroundColor:
                                                colorScheme(context).surface,
                                            iconColor:
                                                colorScheme(context).surface,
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

                            // showModalBottomSheet(
                            //   context: context,
                            //   builder: (context) => ReviewBottomSheet(),
                            // );
                          },
                          child: Container(
                            margin: const EdgeInsets.only(bottom: 20),
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 8),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(12),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.grey.withOpacity(0.3),
                                  spreadRadius: 2,
                                  blurRadius: 5,
                                  offset: Offset(0, 3),
                                ),
                              ],
                            ),
                            child: Row(
                              children: [
                                CustomContainer(
                                  borderRadius: 8,
                                  margin: EdgeInsets.only(top: 5),
                                  width: 90,
                                  height: 90,
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(8),
                                    child: Image.network(
                                      'https://satyamskitchen.com/wp-content/uploads/2021/03/Chicken-Karahi.jpg',
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),

                                const SizedBox(width: 5),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        Text(
                                          'Nike Sneakers',
                                          style: textTheme(context)
                                              .titleMedium
                                              ?.copyWith(
                                                  color: colorScheme(context)
                                                      .onSurface,
                                                  fontWeight: FontWeight.w600,
                                                  fontSize: 14,
                                                  letterSpacing: 0.0),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.symmetric(
                                              vertical: 8.0, horizontal: 3),
                                          child: Icon(
                                            Icons.star,
                                            size: 12,
                                            color: AppColor.appYellow,
                                          ),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.symmetric(
                                              vertical: 4.0),
                                          child: Text(
                                            '4.8',
                                            style: textTheme(context)
                                                .labelSmall
                                                ?.copyWith(
                                                    color: colorScheme(context)
                                                        .onSurface,
                                                    fontWeight:
                                                        FontWeight.w500),
                                          ),
                                        ),
                                        SizedBox(
                                          width: index == 0 ? 12 : 8,
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.symmetric(
                                            vertical: 2.0,
                                          ),
                                          child: CustomContainer(
                                              borderRadius: 100,
                                              padding: EdgeInsets.symmetric(
                                                  horizontal: 8, vertical: 4),
                                              color: AppColor.appGreenColor
                                                  .withOpacity(.15),
                                              // color: colorScheme(context)
                                              //     .onSurface
                                              //     .withOpacity(.22),
                                              child: Text(
                                                  index == 0
                                                      ? 'Waiting'
                                                      : 'In progress',
                                                  style: textTheme(context)
                                                      .bodySmall
                                                      ?.copyWith(
                                                          color: index == 0
                                                              ? colorScheme(
                                                                      context)
                                                                  .onSurface
                                                              : AppColor
                                                                  .appGreenColor,
                                                          fontSize: index == 0
                                                              ? 10
                                                              : 8))),
                                        ),
                                      ],
                                    ),
                                    CustomContainer(
                                      borderRadius: 100,
                                      padding: EdgeInsets.symmetric(
                                          horizontal: 10, vertical: 2),
                                      color:
                                          AppColor.purpleShade.withOpacity(.60),
                                      child: Text(
                                        "Variations: Spicy",
                                        style: textTheme(context)
                                            .bodySmall
                                            ?.copyWith(
                                                fontSize: 9,
                                                color: colorScheme(context)
                                                    .secondary
                                                    .withOpacity(0.5),
                                                fontWeight: FontWeight.w500),
                                      ),
                                    ),
                                    Text(
                                      "Seller: M.Arslan",
                                      style: textTheme(context)
                                          .bodySmall
                                          ?.copyWith(
                                              fontSize: 10,
                                              color: colorScheme(context)
                                                  .onSurface
                                                  .withOpacity(0.5),
                                              fontWeight: FontWeight.w400),
                                    ),
                                    Container(
                                      width: MediaQuery.of(context).size.width *
                                          0.6,
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(
                                            '\$34.00',
                                            style: textTheme(context)
                                                .labelSmall
                                                ?.copyWith(
                                                    fontSize: 14,
                                                    color: colorScheme(context)
                                                        .onSurface,
                                                    fontWeight:
                                                        FontWeight.w500),
                                          ),
                                          Text(
                                            '29 Nov, 01:20 pm ',
                                            style: textTheme(context)
                                                .labelSmall
                                                ?.copyWith(
                                                    fontSize: 9,
                                                    color: colorScheme(context)
                                                        .onSurface,
                                                    fontWeight:
                                                        FontWeight.w600),
                                          )
                                        ],
                                      ),
                                    ),
                                    Text(
                                      '\$ 40.00',
                                      style: textTheme(context)
                                          .bodySmall
                                          ?.copyWith(
                                              decorationColor:
                                                  colorScheme(context)
                                                      .onSurface
                                                      .withOpacity(.5),
                                              decorationThickness: 1,
                                              decoration: TextDecoration
                                                  .lineThrough,
                                              decorationStyle:
                                                  TextDecorationStyle.solid,
                                              fontSize: 9,
                                              color: colorScheme(context)
                                                  .onSurface
                                                  .withOpacity(.50),
                                              fontWeight: FontWeight.w500),
                                    ),
                                  ],
                                ),
                                SizedBox(
                                  width: 5,
                                ),

                                // Expanded(
                                //   child: Column(
                                //     children: [
                                //       Row(
                                //         mainAxisAlignment:
                                //             MainAxisAlignment.spaceBetween,
                                //         children: [
                                //           Text(
                                //             'Nike Sneakers',
                                //             style: textTheme(context)
                                //                 .titleMedium
                                //                 ?.copyWith(
                                //                     color: colorScheme(context)
                                //                         .onSurface,
                                //                     fontWeight: FontWeight.w600,
                                //                     fontSize: 16,
                                //                     letterSpacing: 0.0),
                                //           ),
                                //           CustomContainer(
                                //               borderRadius: 100,
                                //               padding: EdgeInsets.symmetric(
                                //                   horizontal: 8, vertical: 4),
                                //               color: AppColor.greenish
                                //                   .withOpacity(.22),
                                //               child: Text('In-Progress',
                                //                   style: textTheme(context)
                                //                       .bodySmall
                                //                       ?.copyWith(
                                //                           color:
                                //                               AppColor.greenish,
                                //                           fontSize: 10))),
                                //         ],
                                //       ),
                                //       Row(
                                //         children: [
                                //           Text(
                                //             "Variations: Spicy",
                                //             style: textTheme(context)
                                //                 .bodySmall
                                //                 ?.copyWith(
                                //                     color: colorScheme(context)
                                //                         .onSurface
                                //                         .withOpacity(0.5),
                                //                     fontWeight:
                                //                         FontWeight.w400),
                                //           ),
                                //         ],
                                //       ),
                                //       SizedBox(
                                //         height: 3,
                                //       ),
                                //       Row(
                                //         children: [
                                //           Text(
                                //             "Seller: M.Arslan",
                                //             style: textTheme(context)
                                //                 .bodySmall
                                //                 ?.copyWith(
                                //                     color: colorScheme(context)
                                //                         .onSurface
                                //                         .withOpacity(0.5),
                                //                     fontWeight:
                                //                         FontWeight.w400),
                                //           ),
                                //         ],
                                //       ),
                                //       SizedBox(
                                //         height: 10,
                                //       ),
                                //       Row(
                                //           mainAxisAlignment:
                                //               MainAxisAlignment.spaceBetween,
                                //           children: [
                                //             Column(
                                //               children: [
                                //                 Row(
                                //                   children: [
                                //                     Row(
                                //                       children: [
                                //                         Text(
                                //                           '4.8',
                                //                           style: textTheme(
                                //                                   context)
                                //                               .labelSmall
                                //                               ?.copyWith(
                                //                                   color: colorScheme(
                                //                                           context)
                                //                                       .onSurface,
                                //                                   fontWeight:
                                //                                       FontWeight
                                //                                           .w500),
                                //                         ),
                                //                         Row(
                                //                           children: [
                                //                             Icon(
                                //                               Icons.star,
                                //                               size: 7,
                                //                               color: AppColor
                                //                                   .appYellow,
                                //                             ),
                                //                             Icon(
                                //                               Icons.star,
                                //                               size: 7,
                                //                               color: AppColor
                                //                                   .appYellow,
                                //                             ),
                                //                             Icon(
                                //                               Icons.star,
                                //                               size: 7,
                                //                               color: AppColor
                                //                                   .appYellow,
                                //                             ),
                                //                             Icon(
                                //                               Icons.star,
                                //                               size: 7,
                                //                               color: AppColor
                                //                                   .appYellow,
                                //                             ),
                                //                             Icon(
                                //                               Icons.star,
                                //                               size: 7,
                                //                               color: AppColor
                                //                                   .appYellow,
                                //                             ),
                                //                             Icon(
                                //                               Icons.star,
                                //                               size: 7,
                                //                               color: AppColor
                                //                                   .appGreyColor
                                //                                   .withOpacity(
                                //                                       0.2),
                                //                             ),
                                //                           ],
                                //                         )
                                //                       ],
                                //                     ),
                                //                     SizedBox(
                                //                       width: 10,
                                //                     ),
                                //                     Text(
                                //                       'Upto 33% off',
                                //                       style: textTheme(context)
                                //                           .labelSmall
                                //                           ?.copyWith(
                                //                               fontSize: 5,
                                //                               color: colorScheme(
                                //                                       context)
                                //                                   .error,
                                //                               fontWeight:
                                //                                   FontWeight
                                //                                       .w400),
                                //                     ),
                                //                   ],
                                //                 ),
                                //                 Row(
                                //                   children: [
                                //                     Text(
                                //                       '\$ 34.00',
                                //                       style: textTheme(context)
                                //                           .labelSmall
                                //                           ?.copyWith(
                                //                               color: colorScheme(
                                //                                       context)
                                //                                   .onSurface,
                                //                               fontWeight:
                                //                                   FontWeight
                                //                                       .w500),
                                //                     ),
                                //                     SizedBox(
                                //                       width: 20,
                                //                     ),
                                //                     Text(
                                //                       '\$ 64.00',
                                //                       style: textTheme(context)
                                //                           .labelSmall
                                //                           ?.copyWith(
                                //                               color: colorScheme(
                                //                                       context)
                                //                                   .onSurface
                                //                                   .withOpacity(
                                //                                       0.5),
                                //                               fontWeight:
                                //                                   FontWeight
                                //                                       .w500),
                                //                     ),
                                //                   ],
                                //                 ),
                                //               ],
                                //             ),
                                //             Column(
                                //               children: [
                                //                 Text(
                                //                   '29 Nov,01:20',
                                //                   style: textTheme(context)
                                //                       .labelSmall
                                //                       ?.copyWith(
                                //                           color: colorScheme(
                                //                                   context)
                                //                               .onSurface,
                                //                           fontWeight:
                                //                               FontWeight.w500),
                                //                 ),
                                //                 Text(
                                //                   'OrderID:3132436',
                                //                   style: textTheme(context)
                                //                       .labelSmall
                                //                       ?.copyWith(
                                //                           fontSize: 9,
                                //                           color: colorScheme(
                                //                                   context)
                                //                               .onSurface,
                                //                           fontWeight:
                                //                               FontWeight.w600),
                                //                 ),
                                //               ],
                                //             )
                                //           ]),
                                //     ],
                                //   ),
                                // )
                              ],
                            ),
                          ),
                        );
                      }),
                  ListView.builder(
                      itemCount: 3,
                      itemBuilder: (context, index) {
                        return Container(
                          margin: const EdgeInsets.only(bottom: 20),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 5),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey.withOpacity(0.3),
                                spreadRadius: 2,
                                blurRadius: 5,
                                offset: Offset(0, 3),
                              ),
                            ],
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(top: 5),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(8),
                                  child: Image.network(
                                    'https://mudgeerabaspices.com.au/wp-content/uploads/kashmiri-almond-korma-recipe.png',
                                    width: 85,
                                    height: 75,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  children: [
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          'Chicken Qorma',
                                          style: textTheme(context)
                                              .titleSmall
                                              ?.copyWith(
                                                  color: colorScheme(context)
                                                      .onSurface,
                                                  fontWeight: FontWeight.w600,
                                                  fontSize: 16,
                                                  letterSpacing: 0.0),
                                        ),
                                        Text(
                                          '29 Nov, 01:20 pm ',
                                          style: textTheme(context)
                                              .labelSmall
                                              ?.copyWith(
                                                  fontSize: 9,
                                                  color: colorScheme(context)
                                                      .onSurface,
                                                  fontWeight: FontWeight.w500,
                                                  letterSpacing: 0.0),
                                        ),
                                      ],
                                    ),
                                    Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(
                                            '\$50.00',
                                            style: textTheme(context)
                                                .titleMedium
                                                ?.copyWith(
                                                  color: colorScheme(context)
                                                      .error,
                                                ),
                                          ),
                                          Row(
                                            children: [
                                              Container(
                                                height: 10,
                                                width: 10,
                                                child: Icon(
                                                  Icons.check,
                                                  size: 7,
                                                  color: AppColor.lightOrange,
                                                ),
                                                decoration: BoxDecoration(
                                                    shape: BoxShape.circle,
                                                    border: Border.all(
                                                        color: AppColor
                                                            .lightOrange)),
                                              ),
                                              SizedBox(
                                                width: 4,
                                              ),
                                              Text(
                                                'Order deliverd',
                                                style: textTheme(context)
                                                    .bodySmall
                                                    ?.copyWith(
                                                      color:
                                                          AppColor.lightOrange,
                                                      fontWeight:
                                                          FontWeight.w300,
                                                    ),
                                              ),
                                            ],
                                          ),
                                        ]),
                                    Row(
                                      children: [
                                        Text(
                                          '2 Items',
                                          style: textTheme(context)
                                              .bodySmall
                                              ?.copyWith(
                                                  color: colorScheme(context)
                                                      .onSurface,
                                                  fontWeight: FontWeight.w400),
                                        ),
                                      ],
                                    ),
                                    SizedBox(
                                      height: 10,
                                    ),
                                    Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          CustomContainer(
                                            onTap: () {
                                              showModalBottomSheet(
                                                context: context,
                                                builder: (context) =>
                                                    SellerReviewBottomSheet(),
                                              );
                                            },
                                            height: 26,
                                            padding: EdgeInsets.symmetric(
                                                horizontal: 5),
                                            color: colorScheme(context)
                                                .onSurface
                                                .withOpacity(0.1),
                                            borderRadius: 100,
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.spaceEvenly,
                                              children: [
                                                SizedBox(
                                                  width: 5,
                                                ),
                                                Text(
                                                  'Write a review',
                                                  style: textTheme(context)
                                                      .bodySmall
                                                      ?.copyWith(
                                                          color: colorScheme(
                                                                  context)
                                                              .onSurface
                                                              .withOpacity(0.6),
                                                          fontWeight:
                                                              FontWeight.w500,
                                                          fontSize: 10),
                                                ),
                                                Icon(
                                                  Icons.keyboard_arrow_down,
                                                  color: colorScheme(context)
                                                      .onSurface
                                                      .withOpacity(0.3),
                                                )
                                              ],
                                            ),
                                          ),
                                          CustomContainer(
                                            color: colorScheme(context).surface,
                                            borderRadius: 100,
                                            height: 23,
                                            padding: EdgeInsets.symmetric(
                                                horizontal: 5),
                                            borderColor:
                                                colorScheme(context).secondary,
                                            child: Center(
                                              child: Text(
                                                'Order Again',
                                                style: textTheme(context)
                                                    .bodySmall
                                                    ?.copyWith(
                                                        fontSize: 8,
                                                        color:
                                                            colorScheme(context)
                                                                .secondary),
                                              ),
                                            ),
                                          ),
                                          Column(
                                            children: [
                                              Image.asset(
                                                AppImages.messageImage,
                                                height: 30,
                                                width: 30,
                                              ),
                                              Text(
                                                'Message',
                                                style: TextStyle(
                                                    fontSize: 5,
                                                    color: colorScheme(context)
                                                        .primary),
                                              )
                                            ],
                                          )
                                        ]),
                                  ],
                                ),
                              )
                            ],
                          ),
                        );
                      }),
                  ListView.builder(
                      itemCount: 3,
                      itemBuilder: (context, index) {
                        return Container(
                          margin: const EdgeInsets.only(bottom: 20),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 5),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey.withOpacity(0.3),
                                spreadRadius: 2,
                                blurRadius: 5,
                                offset: Offset(0, 3),
                              ),
                            ],
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(top: 5),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(8),
                                  child: Image.network(
                                    'https://mudgeerabaspices.com.au/wp-content/uploads/kashmiri-almond-korma-recipe.png',
                                    width: 85,
                                    height: 75,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  children: [
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          'Chicken Qorma',
                                          style: textTheme(context)
                                              .titleSmall
                                              ?.copyWith(
                                                  color: colorScheme(context)
                                                      .onSurface,
                                                  fontWeight: FontWeight.w600,
                                                  fontSize: 16,
                                                  letterSpacing: 0.0),
                                        ),
                                        Text(
                                          '29 Nov, 01:20 pm ',
                                          style: textTheme(context)
                                              .labelSmall
                                              ?.copyWith(
                                                  fontSize: 9,
                                                  color: colorScheme(context)
                                                      .onSurface,
                                                  fontWeight: FontWeight.w500,
                                                  letterSpacing: 0.0),
                                        ),
                                      ],
                                    ),
                                    Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(
                                            '\$50.00',
                                            style: textTheme(context)
                                                .titleMedium
                                                ?.copyWith(
                                                  color: colorScheme(context)
                                                      .error,
                                                ),
                                          ),
                                          Row(
                                            children: [
                                              Container(
                                                height: 10,
                                                width: 10,
                                                child: Icon(
                                                  Icons.check,
                                                  size: 7,
                                                  color: AppColor.lightOrange,
                                                ),
                                                decoration: BoxDecoration(
                                                    shape: BoxShape.circle,
                                                    border: Border.all(
                                                        color: AppColor
                                                            .lightOrange)),
                                              ),
                                              SizedBox(
                                                width: 4,
                                              ),
                                              Text(
                                                'Order deliverd',
                                                style: textTheme(context)
                                                    .bodySmall
                                                    ?.copyWith(
                                                      color:
                                                          AppColor.lightOrange,
                                                      fontWeight:
                                                          FontWeight.w300,
                                                    ),
                                              ),
                                            ],
                                          ),
                                        ]),
                                    Row(
                                      children: [
                                        Text(
                                          '2 Items',
                                          style: textTheme(context)
                                              .bodySmall
                                              ?.copyWith(
                                                  color: colorScheme(context)
                                                      .onSurface,
                                                  fontWeight: FontWeight.w400),
                                        ),
                                      ],
                                    ),
                                    SizedBox(
                                      height: 10,
                                    ),
                                  ],
                                ),
                              )
                            ],
                          ),
                        );
                      }),
                ],
              ),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}
