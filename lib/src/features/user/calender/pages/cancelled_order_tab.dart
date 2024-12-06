import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/app_colors.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_application_copcup/src/features/seller/seller_order/provider/seller_order_provider.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class CancelledOrderTab extends StatefulWidget {
  const CancelledOrderTab({super.key});

  @override
  State<CancelledOrderTab> createState() => _CancelledOrderTabState();
}

class _CancelledOrderTabState extends State<CancelledOrderTab> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider = Provider.of<SellerOrderProvider>(context, listen: false);
      if (provider.allOrders.isEmpty) {
        provider.getAllOrders(context: context);
      }
    });
  }

  Future<void> getAllOrders() async {
    final provider = Provider.of<SellerOrderProvider>(context, listen: false);
    await provider.getAllOrders(context: context);
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () => getAllOrders(),
      child: Consumer<SellerOrderProvider>(
        builder: (context, provider, child) {
          if (provider.isAllOrdersLoading) {
            return Center(
              child: CircularProgressIndicator(),
            );
          }
          final data = provider.allOrders
              .where(
                (order) => order.status == "canceled",
              )
              .toList();

          if (data.isEmpty) {
            return Center(
              child: Text("No Cancelled Order"),
            );
          }
          return ListView.builder(
              itemCount: data.length,
              itemBuilder: (context, index) {
                final order = provider.allOrders[index];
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
                                            color:
                                                colorScheme(context).onSurface,
                                            fontWeight: FontWeight.w600,
                                            fontSize: 16,
                                            letterSpacing: 0.0),
                                  ),
                                  Text(
                                    DateFormat("dd MMM,hh:mm a")
                                        .format(order.createdAt),
                                    // '29 Nov, 01:20 pm ',
                                    style: textTheme(context)
                                        .labelSmall
                                        ?.copyWith(
                                            fontSize: 9,
                                            color:
                                                colorScheme(context).onSurface,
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
                                      '\$${order.amount}',
                                      style: textTheme(context)
                                          .titleMedium
                                          ?.copyWith(
                                            color: colorScheme(context).error,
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
                                                  color: AppColor.lightOrange)),
                                        ),
                                        SizedBox(
                                          width: 4,
                                        ),
                                        Text(
                                          'Order Cancel',
                                          style: textTheme(context)
                                              .bodySmall
                                              ?.copyWith(
                                                color: AppColor.lightOrange,
                                                fontWeight: FontWeight.w300,
                                              ),
                                        ),
                                      ],
                                    ),
                                  ]),
                              Row(
                                children: [
                                  Text(
                                    '${order.orderItems.length} Items',
                                    style: textTheme(context)
                                        .bodySmall
                                        ?.copyWith(
                                            color:
                                                colorScheme(context).onSurface,
                                            fontWeight: FontWeight.w400),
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
              });
        },
      ),
    );
  }
}
