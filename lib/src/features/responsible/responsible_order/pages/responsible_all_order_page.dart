import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/app_colors.dart';
import 'package:flutter_application_copcup/src/common/constants/app_images.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_container.dart';

import '../model/responsible_order_model.dart';

class ResponsibleAllOrderPage extends StatelessWidget {
  const ResponsibleAllOrderPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: responsibleInProgressList.length,
              itemBuilder: (context, index) => Container(
                height: 120,
                child: Column(
                  children: [
                    Row(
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
                              '${responsibleOrderCompleteList[index].name}',
                              style: textTheme(context).titleMedium?.copyWith(
                                  color: colorScheme(context).onSurface,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 16),
                            ),
                            Text(
                              'Variations: ${responsibleInProgressList[index].variation}',
                              style: textTheme(context).titleMedium?.copyWith(
                                  color: colorScheme(context)
                                      .onSurface
                                      .withOpacity(.5),
                                  fontWeight: FontWeight.w400,
                                  fontSize: 11),
                            ),
                            Text(
                              'Seller:${responsibleInProgressList[index].seller}',
                              style: textTheme(context).titleMedium?.copyWith(
                                  color: colorScheme(context)
                                      .onSurface
                                      .withOpacity(.5),
                                  fontWeight: FontWeight.w400,
                                  fontSize: 11),
                            ),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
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
                                              padding:
                                                  const EdgeInsets.symmetric(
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
                                      '\$ ${responsibleInProgressList[index].price}',
                                      style: textTheme(context)
                                          .bodySmall
                                          ?.copyWith(
                                              color: colorScheme(context)
                                                  .onSurface,
                                              fontSize: 10,
                                              fontWeight: FontWeight.w600),
                                    ),
                                  ],
                                ),
                                SizedBox(
                                  width: 20,
                                ),
                                Column(
                                  children: [
                                    Text(
                                      'Upto 33% off',
                                      style: textTheme(context)
                                          .bodySmall
                                          ?.copyWith(
                                              color:
                                                  colorScheme(context)
                                                      .onSurface
                                                      .withOpacity(.5),
                                              decorationColor:
                                                  colorScheme(context)
                                                      .error
                                                      .withOpacity(.5),
                                              fontSize: 8),
                                    ),
                                    Text(
                                      '\$64.00',
                                      style: textTheme(context)
                                          .bodySmall
                                          ?.copyWith(
                                              color:
                                                  colorScheme(context)
                                                      .onSurface
                                                      .withOpacity(.5),
                                              decoration: TextDecoration
                                                  .lineThrough,
                                              decorationColor:
                                                  colorScheme(context)
                                                      .onSurface
                                                      .withOpacity(.5),
                                              fontSize: 10),
                                    ),
                                  ],
                                ),
                              ],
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
                          ],
                        )
                      ],
                    ),
                    Divider(
                      color: AppColor.appGreyColor.withOpacity(0.4),
                    )
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
