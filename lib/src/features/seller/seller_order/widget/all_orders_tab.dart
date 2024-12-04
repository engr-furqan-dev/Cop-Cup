import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/main.dart';
import 'package:flutter_application_copcup/src/common/constants/app_colors.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_container.dart';
import 'package:flutter_application_copcup/src/features/seller/home/model/seller_food_model.dart';
import 'package:flutter_application_copcup/src/features/seller/seller_order/provider/seller_order_provider.dart';
import 'package:flutter_application_copcup/src/features/seller/seller_order/widget/seller_order_dialog.dart';
import 'package:flutter_application_copcup/src/features/user/profile/provider/user_data_provider.dart';
import 'package:intl/intl.dart';
import 'package:loader_overlay/loader_overlay.dart';
import 'package:provider/provider.dart';

class AllOrdersTab extends StatefulWidget {
  const AllOrdersTab({super.key});

  @override
  State<AllOrdersTab> createState() => _AllOrdersTabState();
}

class _AllOrdersTabState extends State<AllOrdersTab> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider = Provider.of<SellerOrderProvider>(context, listen: false);
      provider.getAllOrders(context: context);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<SellerOrderProvider>(
      builder: (context, provider, child) {
        if (provider.isAllOrdersLoading) {
          return Center(
            child: CircularProgressIndicator(),
          );
        }
        final data = provider.allOrders;

        if (data.isEmpty) {
          return Center(
            child: Text("no order found"),
          );
        }

        return ListView.builder(
            itemCount: provider.allOrders.length,
            itemBuilder: (context, index) {
              final order = provider.allOrders[index];
              return InkWell(
                onTap: () async {
                  context.loaderOverlay.show();
                  final userProvider =
                      Provider.of<UserDataProvider>(context, listen: false);
                  final customer =
                      await userProvider.getUserById(userId: order.userId);
                  context.loaderOverlay.hide();
                  if (customer != null) {
                    print(customer);
                    print(order.status);
                    sellerOrderDialog(
                      context: context,
                      order: order,
                      customer: customer,
                      isAccepted: order.status == 'In Progress' ? true : false,
                    );
                  }
                },
                child: Container(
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
                            height: 75,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Chicken Karahi',
                                  style: textTheme(context)
                                      .titleMedium
                                      ?.copyWith(
                                          color: colorScheme(context).onSurface,
                                          fontWeight: FontWeight.w600,
                                          fontSize: 16,
                                          letterSpacing: 0.0),
                                ),
                                CustomContainer(
                                    borderRadius: 100,
                                    padding: EdgeInsets.symmetric(
                                        horizontal: 8, vertical: 4),
                                    color: AppColor.greenish.withOpacity(.22),
                                    child: Text(order.status,
                                        style: textTheme(context)
                                            .bodySmall
                                            ?.copyWith(
                                                color: AppColor.greenish,
                                                fontSize: 10))),
                              ],
                            ),
                            Row(
                              children: [
                                Text('Variations: Spicy',
                                    style: textTheme(context)
                                        .bodySmall
                                        ?.copyWith(
                                            color: colorScheme(context).primary,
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
                                  style: textTheme(context).bodySmall?.copyWith(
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
                                        '\$${order.amount}',
                                        style: textTheme(context)
                                            .titleMedium
                                            ?.copyWith(
                                                color: colorScheme(context)
                                                    .onSurface,
                                                fontWeight: FontWeight.w500),
                                      ),
                                    ],
                                  ),
                                  Column(
                                    children: [
                                      Text(
                                        DateFormat("dd MMM,hh:mm a")
                                            .format(order.createdAt),
                                        // '29 Nov,01:20',
                                        style: textTheme(context)
                                            .labelSmall
                                            ?.copyWith(
                                                color: colorScheme(context)
                                                    .onSurface,
                                                fontWeight: FontWeight.w500),
                                      ),
                                      Text(
                                        'OrderID:${order.id}',
                                        style: textTheme(context)
                                            .labelSmall
                                            ?.copyWith(
                                                fontSize: 9,
                                                color:
                                                    colorScheme(context).error,
                                                fontWeight: FontWeight.w600),
                                      ),
                                    ],
                                  )
                                ]),
                          ],
                        ),
                      )
                    ],
                  ),
                ),
              );
            });
      },
    );
  }
}
