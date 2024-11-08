import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/app_colors.dart';
import 'package:flutter_application_copcup/src/common/constants/app_images.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_container.dart';

class SellerAllOrderPage extends StatelessWidget {
  const SellerAllOrderPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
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
                      style: textTheme(context).titleMedium?.copyWith(
                          color: colorScheme(context).onSurface,
                          fontWeight: FontWeight.w600,
                          fontSize: 16),
                    ),
                    Text(
                      'Variations: Spicy',
                      style: textTheme(context).titleMedium?.copyWith(
                          color: colorScheme(context).onSurface.withOpacity(.5),
                          fontWeight: FontWeight.w400,
                          fontSize: 11),
                    ),
                    Text(
                      'Seller: M.Arslan',
                      style: textTheme(context).titleMedium?.copyWith(
                          color: colorScheme(context).onSurface.withOpacity(.5),
                          fontWeight: FontWeight.w400,
                          fontSize: 11),
                    ),
                    Row(
                      children: [
                        Text(
                          '4.8',
                          style: textTheme(context).titleMedium?.copyWith(
                              color: colorScheme(context).onSurface,
                              fontWeight: FontWeight.w500,
                              fontSize: 10),
                        ),
                        SizedBox(
                          width: 5,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: List.generate(5, (index) {
                            return Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: .05),
                              child: Icon(
                                Icons.star,
                                size: 12,
                                color: index < 4
                                    ? AppColor.appYellow
                                    : AppColor.appGreyColor.withOpacity(.5),
                              ),
                            );
                          }),
                        )
                      ],
                    ),
                    Text(
                      'Time Taken: 10:15 AM',
                      style: textTheme(context).titleMedium?.copyWith(
                          color: colorScheme(context).onSurface.withOpacity(.5),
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
                        padding:
                            EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        color: AppColor.redColor.withOpacity(.22),
                        child: Text('In-Progress',
                            style: textTheme(context).bodySmall?.copyWith(
                                color: AppColor.redColor, fontSize: 10))),
                    SizedBox(
                      height: 5,
                    ),
                    Text(
                      '\$64.00',
                      style: textTheme(context).bodySmall?.copyWith(
                          color: colorScheme(context).onSurface.withOpacity(.5),
                          decoration: TextDecoration.lineThrough,
                          decorationColor:
                              colorScheme(context).onSurface.withOpacity(.5),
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
                          color: colorScheme(context).onSurface.withOpacity(.5),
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
    );
  }
}
