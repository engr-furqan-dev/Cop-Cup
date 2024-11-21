import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/app_colors.dart';
import 'package:flutter_application_copcup/src/common/constants/app_images.dart';

import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_app_bar.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_container.dart';
import 'package:flutter_application_copcup/src/features/user/calender/widgets/review_bottom_sheet.dart';
import 'package:go_router/go_router.dart';

class AllOrdersPage extends StatefulWidget {
  const AllOrdersPage({super.key});

  @override
  State<AllOrdersPage> createState() => _AllOrdersPageState();
}

class _AllOrdersPageState extends State<AllOrdersPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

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
                    color: colorScheme(context).primary,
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
                        return Container(
                          margin: const EdgeInsets.only(bottom: 20),
                          padding: const EdgeInsets.all(20),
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
                                    'https://images.slurrp.com/prod/recipe_images/transcribe/main%20course/shahi-chicken-korma.webp?impolicy=slurrp-20210601&width=1200&height=675',
                                    width: 95,
                                    height: 89,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Column(
                                  children: [
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          'Chicken Karahi',
                                          style: textTheme(context)
                                              .titleMedium
                                              ?.copyWith(
                                                  color: colorScheme(context)
                                                      .onSurface,
                                                  fontWeight: FontWeight.w600,
                                                  fontSize: 16,
                                                  letterSpacing: 0.0),
                                        ),
                                        CustomContainer(
                                            borderRadius: 100,
                                            padding: EdgeInsets.symmetric(
                                                horizontal: 8, vertical: 4),
                                            color: AppColor.greenish
                                                .withOpacity(.22),
                                            child: Text('In-Progress',
                                                style: textTheme(context)
                                                    .bodySmall
                                                    ?.copyWith(
                                                        color:
                                                            AppColor.greenish,
                                                        fontSize: 10))),
                                      ],
                                    ),
                                    Row(
                                      children: [
                                        Text('Variations: Spicy',
                                            style: textTheme(context)
                                                .bodySmall
                                                ?.copyWith(
                                                    color: colorScheme(context)
                                                        .primary,
                                                    fontSize: 10)),
                                      ],
                                    ),
                                    SizedBox(
                                      height: 3,
                                    ),
                                    Row(
                                      children: [
                                        Text(
                                          "Seller: M.Arslan",
                                          style: textTheme(context)
                                              .bodySmall
                                              ?.copyWith(
                                                  color: colorScheme(context)
                                                      .onSurface
                                                      .withOpacity(0.5),
                                                  fontWeight: FontWeight.w400),
                                        ),
                                      ],
                                    ),
                                    Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Column(
                                            children: [
                                              Text(
                                                '\$ 34.00',
                                                style: textTheme(context)
                                                    .titleMedium
                                                    ?.copyWith(
                                                        color:
                                                            colorScheme(context)
                                                                .onSurface,
                                                        fontWeight:
                                                            FontWeight.w500),
                                              ),
                                            ],
                                          ),
                                          Column(
                                            children: [
                                              Text(
                                                '29 Nov,01:20',
                                                style: textTheme(context)
                                                    .labelSmall
                                                    ?.copyWith(
                                                        color:
                                                            colorScheme(context)
                                                                .onSurface,
                                                        fontWeight:
                                                            FontWeight.w500),
                                              ),
                                              Text(
                                                'OrderID:3132436',
                                                style: textTheme(context)
                                                    .labelSmall
                                                    ?.copyWith(
                                                        fontSize: 9,
                                                        color:
                                                            colorScheme(context)
                                                                .error,
                                                        fontWeight:
                                                            FontWeight.w600),
                                              ),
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
                          padding: const EdgeInsets.all(15),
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
                                                isScrollControlled: true,
                                                shape:
                                                    const RoundedRectangleBorder(
                                                  borderRadius:
                                                      BorderRadius.vertical(
                                                          top: Radius.circular(
                                                              16)),
                                                ),
                                                builder: (context) =>
                                                    ReviewBottomSheet(),
                                              );
                                            },
                                            height: 26,
                                            width: 110,
                                            color: colorScheme(context)
                                                .onSurface
                                                .withOpacity(0.1),
                                            borderRadius: 100,
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.spaceEvenly,
                                              children: [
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
                                                          fontSize: 11),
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
                          margin: const EdgeInsets.only(bottom: 10),
                          padding: const EdgeInsets.all(16),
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
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(top: 5),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(8),
                                  child: Image.network(
                                    'https://foodess.com/wp-content/uploads/2023/02/The-BEST-chicken-korma-recipe-768x1024.jpg',
                                    width: 90,
                                    height: 75,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                              Expanded(
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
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
                                                  'Order Cancel',
                                                  style: textTheme(context)
                                                      .bodySmall
                                                      ?.copyWith(
                                                        color: AppColor
                                                            .lightOrange,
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
                                                    fontWeight:
                                                        FontWeight.w400),
                                          ),
                                        ],
                                      ),
                                      SizedBox(
                                        height: 10,
                                      ),
                                    ],
                                  ),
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
