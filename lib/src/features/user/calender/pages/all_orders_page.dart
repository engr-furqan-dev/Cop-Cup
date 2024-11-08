import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/app_colors.dart';
import 'package:flutter_application_copcup/src/common/constants/app_images.dart';

import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_app_bar.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_container.dart';

import 'package:flutter_application_copcup/src/routes/go_router.dart';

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
                padding: const EdgeInsets.all(8.0),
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
                    Tab(text: "Canceled"),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  OrderList(),
                  ListView.builder(itemBuilder: (context, index) {
                    return Container(
                      margin: const EdgeInsets.only(bottom: 20),
                      padding: const EdgeInsets.all(12),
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
                          ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: Image.network(
                              'https://satyamskitchen.com/wp-content/uploads/2021/03/Chicken-Karahi.jpg', // Replace with actual image URL
                              width: 80,
                              height: 75,
                              fit: BoxFit.cover,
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
                                      'Nike Sneakers',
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
                                          .bodySmall
                                          ?.copyWith(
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
                                    Row(
                                      children: [
                                        Container(
                                          height: 12,
                                          width: 12,
                                          child: Icon(
                                            Icons.check,
                                            size: 10,
                                            color: AppColor.lightOrange,
                                          ),
                                          decoration: BoxDecoration(
                                              shape: BoxShape.circle,
                                              border: Border.all(
                                                  color: AppColor.lightOrange)),
                                        ),
                                        SizedBox(
                                          width: 5,
                                        ),
                                        Text(
                                          'Order delivered',
                                          style: textTheme(context)
                                              .bodyLarge
                                              ?.copyWith(
                                                color: AppColor.lightOrange,
                                                fontWeight: FontWeight.w300,
                                              ),
                                        ),
                                      ],
                                    ),
                                    Row(children: [
                                      Text('2 items',
                                          style: textTheme(context)
                                              .bodySmall
                                              ?.copyWith(
                                                  color: colorScheme(context)
                                                      .primary,
                                                  fontSize: 8.5,
                                                  fontWeight: FontWeight.w500)),
                                      SizedBox(
                                        height: 5,
                                      ),
                                      Text(
                                        '\$50.00',
                                        style: textTheme(context)
                                            .titleMedium
                                            ?.copyWith(
                                              color: colorScheme(context).error,
                                            ),
                                      ),
                                    ]),
                                  ],
                                ),
                                Row(
                                  children: [
                                    Text(
                                      'Order ID:',
                                      style: textTheme(context)
                                          .bodySmall
                                          ?.copyWith(
                                              color: colorScheme(context)
                                                  .onSurface,
                                              fontWeight: FontWeight.w600),
                                    ),
                                    SizedBox(
                                      width: 5,
                                    ),
                                    Text(
                                      '3132456767',
                                      style: textTheme(context)
                                          .bodySmall
                                          ?.copyWith(
                                              color: colorScheme(context)
                                                  .onSurface,
                                              fontWeight: FontWeight.w600),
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
                                        onTap: () {},
                                        height: 26,
                                        width: 90,
                                        color: colorScheme(context).primary,
                                        borderRadius: 100,
                                        child: Center(
                                            child: Text(
                                          'Leave a review',
                                          style: textTheme(context)
                                              .bodySmall
                                              ?.copyWith(
                                                  color: colorScheme(context)
                                                      .surface,
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: 11),
                                        )),
                                      ),
                                      CustomContainer(
                                        onTap: () {},
                                        height: 26,
                                        width: 90,
                                        color: colorScheme(context).surface,
                                        borderColor:
                                            colorScheme(context).primary,
                                        borderRadius: 100,
                                        child: Center(
                                            child: Text(
                                          'Order Again',
                                          style: textTheme(context)
                                              .bodySmall
                                              ?.copyWith(
                                                  color: colorScheme(context)
                                                      .secondary,
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: 11),
                                        )),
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
                  ListView.builder(itemBuilder: (context, index) {
                    return Container(
                      margin: const EdgeInsets.only(bottom: 10),
                      padding: const EdgeInsets.all(12),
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
                          ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: Image.network(
                              'https://satyamskitchen.com/wp-content/uploads/2021/03/Chicken-Karahi.jpg', // Replace with actual image URL
                              width: 90,
                              height: 75,
                              fit: BoxFit.cover,
                            ),
                          ),
                          Expanded(
                            child: Column(
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  children: [
                                    Text(
                                      'Nike Sneakers',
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
                                      '29 Nov,01:20 pm ',
                                      style: textTheme(context)
                                          .labelMedium
                                          ?.copyWith(
                                              color: colorScheme(context)
                                                  .onSurface,
                                              fontWeight: FontWeight.w500,
                                              letterSpacing: 0.0),
                                    ),
                                  ],
                                ),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  children: [
                                    Row(
                                      children: [
                                        Container(
                                          height: 12,
                                          width: 12,
                                          child: Icon(
                                            Icons.check,
                                            size: 10,
                                            color: AppColor.lightOrange,
                                          ),
                                          decoration: BoxDecoration(
                                              shape: BoxShape.circle,
                                              border: Border.all(
                                                  color: AppColor.lightOrange)),
                                        ),
                                        SizedBox(
                                          width: 3,
                                        ),
                                        Text(
                                          'Order Cancel',
                                          style: textTheme(context)
                                              .bodyLarge
                                              ?.copyWith(
                                                color: AppColor.lightOrange,
                                                fontWeight: FontWeight.w300,
                                              ),
                                        ),
                                      ],
                                    ),
                                    Row(children: [
                                      Text('2 items',
                                          style: textTheme(context)
                                              .bodySmall
                                              ?.copyWith(
                                                  color: colorScheme(context)
                                                      .primary,
                                                  fontSize: 8.5,
                                                  fontWeight: FontWeight.w500)),
                                      Text(
                                        '\$50.00',
                                        style: textTheme(context)
                                            .bodyLarge
                                            ?.copyWith(
                                              color: colorScheme(context).error,
                                            ),
                                      ),
                                    ]),
                                  ],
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

class OrderList extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return SingleChildScrollView(
      child: Column(
        children: [
          ListView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            itemCount: 4,
            itemBuilder: (context, index) {
              return OrderItemCard();
            },
          ),
          SizedBox(
            height: 40,
          ),
          SizedBox(
            width: double.infinity,
            height: size.height * 0.08,
            child: ElevatedButton(
              onPressed: () {
                context.pushNamed(AppRoute.myOrderPage);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: colorScheme(context).surface,
                shape: RoundedRectangleBorder(
                  side: BorderSide(color: colorScheme(context).primary),
                  borderRadius: BorderRadius.circular(30.0),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const SizedBox(
                    width: 40,
                  ),
                  Text('Order Something',
                      style: textTheme(context).titleMedium?.copyWith(
                          color: colorScheme(context).primary,
                          fontWeight: FontWeight.w600)),
                  CircleAvatar(
                    radius: 22,
                    backgroundColor: colorScheme(context).primary,
                    child: Icon(
                      Icons.arrow_forward,
                      color: colorScheme(context).surface,
                      size: 24.0,
                    ),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(
            height: 20,
          ),
        ],
      ),
    );
  }
}

class OrderItemCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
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
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.network(
              'https://satyamskitchen.com/wp-content/uploads/2021/03/Chicken-Karahi.jpg', // Replace with actual image URL
              width: 85,
              height: 75,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 5),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Nike Sneakers',
                  style: textTheme(context).titleSmall?.copyWith(
                      color: colorScheme(context).onSurface,
                      fontWeight: FontWeight.w600),
                ),
                Text(
                  'Variations: Spicy\nSeller: M. Arslan',
                  style: textTheme(context).bodySmall?.copyWith(
                      color: colorScheme(context).onSurface.withOpacity(0.5),
                      fontWeight: FontWeight.w400),
                ),
                Row(
                  children: const [
                    Icon(Icons.star, color: Colors.orange, size: 16),
                    Icon(Icons.star, color: Colors.orange, size: 16),
                    Icon(Icons.star, color: Colors.orange, size: 16),
                    Icon(Icons.star, color: Colors.orange, size: 16),
                    Text(
                      'Upto 33% off',
                      style: TextStyle(color: Colors.red, fontSize: 5),
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Text(
                      '\$34.00 ',
                      style: textTheme(context).bodySmall?.copyWith(
                          color: colorScheme(context).onSurface,
                          fontWeight: FontWeight.w500),
                    ),
                    Text(
                      '\$64.00',
                      style: textTheme(context).bodySmall?.copyWith(
                          color:
                              colorScheme(context).onSurface.withOpacity(0.4),
                          fontWeight: FontWeight.w500),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.green.shade100,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Text(
                  'In Progress',
                  style: TextStyle(
                    color: Colors.green,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                '29 Nov, 01:20 pm\nOrder ID: 3132436',
                style: textTheme(context).bodySmall?.copyWith(
                    color: colorScheme(context).onSurface,
                    fontWeight: FontWeight.w500),
                textAlign: TextAlign.right,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
