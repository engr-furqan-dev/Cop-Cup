import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/app_colors.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_container.dart';
import 'package:flutter_application_copcup/src/features/seller/home/pages/order/model/order_model.dart';

import '../model/responsible_order_model.dart';

class ResponsibleOrderCancelPage extends StatelessWidget {
  const ResponsibleOrderCancelPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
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
                      image: AssetImage(orderCompleteList[index].image),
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
                      orderCompleteList[index].name,
                      style: textTheme(context).titleMedium?.copyWith(
                          color: colorScheme(context).onSurface,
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
                              border: Border.all(color: AppColor.lightOrange)),
                        ),
                        SizedBox(
                          width: 5,
                        ),
                        Text(
                          'Order Cancel',
                          style: textTheme(context).titleMedium?.copyWith(
                              color: AppColor.lightOrange,
                              fontWeight: FontWeight.w300,
                              fontSize: 10),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 5,
                    ),
                  ],
                ),
                Spacer(),
                Padding(
                  padding: const EdgeInsets.only(top: 5.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text('${responsibleOrderCompleteList[index].dayAndTime}',
                          style: textTheme(context).bodySmall?.copyWith(
                              color: AppColor.darkBrown,
                              fontSize: 8.5,
                              fontWeight: FontWeight.w600)),
                      SizedBox(
                        height: 5,
                      ),
                      RichText(
                          text: TextSpan(children: [
                        TextSpan(
                          text: responsibleOrderCompleteList[index].itemCount,
                          style: textTheme(context).bodySmall?.copyWith(
                              color: AppColor.darkBrown, fontSize: 10),
                        ),
                        TextSpan(
                          text:
                              '  \$${responsibleOrderCompleteList[index].price}',
                          style: textTheme(context).bodySmall?.copyWith(
                              color: AppColor.redColor, fontSize: 15),
                        ),
                      ])),
                      Text(
                        'Order ID: ${responsibleOrderCompleteList[index].orderId}',
                        style: textTheme(context).titleMedium?.copyWith(
                            color: colorScheme(context).onSurface,
                            fontWeight: FontWeight.w600,
                            fontSize: 9),
                      ),
                    ],
                  ),
                )
              ],
            ),
          ),
          Divider(
            color: AppColor.appGreyColor.withOpacity(.08),
          )
        ],
      ),
    ));
  }
}
