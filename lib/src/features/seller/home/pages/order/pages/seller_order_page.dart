import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/app_colors.dart';
import 'package:flutter_application_copcup/src/common/constants/app_images.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_app_bar.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_container.dart';
import 'package:flutter_application_copcup/src/features/seller/home/pages/order/model/order_model.dart';
import 'package:flutter_application_copcup/src/features/seller/home/pages/order/provider/seller_order_provider.dart';
import 'package:provider/provider.dart';

class SellerOrderPage extends StatelessWidget {
  const SellerOrderPage({super.key});

  @override
  Widget build(BuildContext context) {
    var m = MediaQuery.of(context).size;
    return Scaffold(
      appBar: CustomAppBar(title: 'Orders'),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 12.0),
        child: Column(
          children: [
            Consumer<SellerOrderProvider>(
              builder: (context, value, child) => CustomContainer(
                height: 50,
                width: double.infinity,
                borderRadius: 100,
                color: colorScheme(context)
                    .onSurface
                    .withOpacity(.08), //AppColor.orderBarColor,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: List.generate(3, (index) {
                    return CustomContainer(
                      onTap: () {
                        value.changeOrderIndexs(index);
                      },
                      borderRadius: 100,
                      padding:
                          EdgeInsets.symmetric(horizontal: 20, vertical: 8.5),
                      color: value.orderIndexs == index
                          ? colorScheme(context).secondary
                          : AppColor.orderBarColor.withOpacity(.00005),
                      child: Text(
                          index == 0
                              ? 'All Order'
                              : index == 1
                                  ? 'Complected'
                                  : 'Canceled',
                          style: textTheme(context).bodyLarge?.copyWith(
                              color: value.orderIndexs == index
                                  ? colorScheme(context).surface
                                  : colorScheme(context).onSurface,
                              fontWeight: FontWeight.w600,
                              fontSize: 12)),
                    );
                  }),
                ),
              ),
            ),
            SizedBox(
              height: 10,
            ),
            Expanded(
                child: PageView(
              children: [
                SizedBox(
                  child: Column(
                    children: [
                      Container(
                        height: 110,
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CustomContainer(
                              margin: EdgeInsets.symmetric(vertical: 5),
                              height: 90,
                              width: 100,
                              image: DecorationImage(
                                  image: AssetImage(AppImages.kfcBroast),
                                  fit: BoxFit.cover),
                            ),
                            SizedBox(
                              width: 8,
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Text(
                                  'KFC Broast',
                                  style: textTheme(context)
                                      .titleMedium
                                      ?.copyWith(
                                          color: colorScheme(context).onSurface,
                                          fontWeight: FontWeight.w600,
                                          fontSize: 16),
                                ),
                                Text(
                                  'Variations: Spicy',
                                  style: textTheme(context)
                                      .titleMedium
                                      ?.copyWith(
                                          color: colorScheme(context)
                                              .onSurface
                                              .withOpacity(.5),
                                          fontWeight: FontWeight.w400,
                                          fontSize: 11),
                                ),
                                Text(
                                  'Seller: M.Arslan',
                                  style: textTheme(context)
                                      .titleMedium
                                      ?.copyWith(
                                          color: colorScheme(context)
                                              .onSurface
                                              .withOpacity(.5),
                                          fontWeight: FontWeight.w400,
                                          fontSize: 11),
                                ),
                                Row(
                                  children: [
                                    Text(
                                      '4.8',
                                      style: textTheme(context)
                                          .titleMedium
                                          ?.copyWith(
                                              color: colorScheme(context)
                                                  .onSurface,
                                              fontWeight: FontWeight.w500,
                                              fontSize: 10),
                                    ),
                                    SizedBox(
                                      width: 5,
                                    ),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      children: List.generate(5, (index) {
                                        return Padding(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: .05),
                                          child: Icon(
                                            Icons.star,
                                            size: 12,
                                            color: index < 4
                                                ? AppColor.appYellow
                                                : AppColor.appGreyColor
                                                    .withOpacity(.5),
                                          ),
                                        );
                                      }),
                                    )
                                  ],
                                ),
                                Text(
                                  'Time Taken: 10:15 AM',
                                  style: textTheme(context)
                                      .titleMedium
                                      ?.copyWith(
                                          color: colorScheme(context)
                                              .onSurface
                                              .withOpacity(.5),
                                          fontWeight: FontWeight.w500,
                                          fontSize: 8),
                                )
                              ],
                            ),
                            Spacer(),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                CustomContainer(
                                    borderRadius: 100,
                                    padding: EdgeInsets.symmetric(
                                        horizontal: 8, vertical: 4),
                                    color: AppColor.redColor.withOpacity(.22),
                                    child: Text('In-Progress',
                                        style: textTheme(context)
                                            .bodySmall
                                            ?.copyWith(
                                                color: AppColor.redColor,
                                                fontSize: 10))),
                                SizedBox(
                                  height: 5,
                                ),
                                Text(
                                  '\$64.00',
                                  style: textTheme(context).bodySmall?.copyWith(
                                      color: colorScheme(context)
                                          .onSurface
                                          .withOpacity(.5),
                                      decoration: TextDecoration.lineThrough,
                                      decorationColor: colorScheme(context)
                                          .onSurface
                                          .withOpacity(.5),
                                      fontSize: 10),
                                ),
                                SizedBox(
                                  height: 5,
                                ),
                                Text(
                                  '\$ 34.00',
                                  style: textTheme(context).bodySmall?.copyWith(
                                      color: colorScheme(context).onSurface,
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600),
                                ),
                                SizedBox(
                                  height: 15,
                                ),
                                Text(
                                  'Time to Prepare: 15 Mints',
                                  style: textTheme(context).bodySmall?.copyWith(
                                      color: colorScheme(context)
                                          .onSurface
                                          .withOpacity(.5),
                                      fontSize: 8,
                                      fontWeight: FontWeight.w500),
                                )
                              ],
                            )
                          ],
                        ),
                      ),
                      Divider(
                        color: AppColor.appGreyColor.withOpacity(.08),
                      )
                    ],
                  ),
                ),
                SizedBox(
                    child: Expanded(
                        child: ListView.builder(
                  itemCount: orderCompleteList.length,
                  itemBuilder: (context, index) => Column(
                    children: [
                      Container(
                        height: 110,
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CustomContainer(
                              margin: EdgeInsets.symmetric(vertical: 5),
                              height: 90,
                              width: 100,
                              image: DecorationImage(
                                  image: AssetImage(
                                      orderCompleteList[index].image),
                                  fit: BoxFit.cover),
                            ),
                            SizedBox(
                              width: 8,
                            ),
                            SizedBox(
                                child: Column(
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      children: [
                                        Text(
                                          orderCompleteList[index].name,
                                          style: textTheme(context)
                                              .titleMedium
                                              ?.copyWith(
                                                  color: colorScheme(context)
                                                      .onSurface,
                                                  fontWeight: FontWeight.w600,
                                                  fontSize: 16,
                                                  letterSpacing: 0.0),
                                        ),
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
                                                      color: AppColor
                                                          .lightOrange)),
                                            ),
                                            SizedBox(
                                              width: 5,
                                            ),
                                            Text(
                                              'Order delivered',
                                              style: textTheme(context)
                                                  .titleMedium
                                                  ?.copyWith(
                                                      color:
                                                          AppColor.lightOrange,
                                                      fontWeight:
                                                          FontWeight.w300,
                                                      fontSize: 10),
                                            ),
                                          ],
                                        ),
                                        SizedBox(
                                          height: 5,
                                        ),
                                        Text(
                                          'Order ID: ${orderCompleteList[index].orderId}',
                                          style: textTheme(context)
                                              .titleMedium
                                              ?.copyWith(
                                                  color: colorScheme(context)
                                                      .onSurface,
                                                  fontWeight: FontWeight.w600,
                                                  fontSize: 9),
                                        ),
                                      ],
                                    ),
                                    SizedBox(
                                      width: 10,
                                    ),
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.end,
                                      children: [
                                        Text(
                                            orderCompleteList[index].dayAndTime,
                                            style: textTheme(context)
                                                .bodySmall
                                                ?.copyWith(
                                                    color: AppColor.darkBrown,
                                                    fontSize: 8.5,
                                                    fontWeight:
                                                        FontWeight.w500)),
                                        SizedBox(
                                          height: 5,
                                        ),
                                        RichText(
                                            text: TextSpan(children: [
                                          TextSpan(
                                            text: orderCompleteList[index]
                                                .itemCount,
                                            style: textTheme(context)
                                                .bodySmall
                                                ?.copyWith(
                                                    color: AppColor.darkBrown,
                                                    fontSize: 10),
                                          ),
                                          TextSpan(
                                            text:
                                                '  \$${orderCompleteList[index].price}',
                                            style: textTheme(context)
                                                .bodySmall
                                                ?.copyWith(
                                                    color: AppColor.redColor,
                                                    fontSize: 15),
                                          ),
                                        ])),
                                      ],
                                    )
                                  ],
                                ),
                                SizedBox(
                                  height: 5,
                                ),
                                Row(
                                  children: [
                                    CustomContainer(
                                      onTap: () {},
                                      height: 26,
                                      width: 121,
                                      color: colorScheme(context).secondary,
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
                                    SizedBox(
                                      width: 5,
                                    ),
                                    CustomContainer(
                                      onTap: () {},
                                      height: 26,
                                      width: 100,
                                      color: colorScheme(context).surface,
                                      borderColor:
                                          colorScheme(context).secondary,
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
                                    )
                                  ],
                                )
                              ],
                            )),
                          ],
                        ),
                      ),
                      Divider(
                        color: AppColor.appGreyColor.withOpacity(.08),
                      )
                    ],
                  ),
                ))),
              ],
            ))
          ],
        ),
      ),
    );
  }
}
