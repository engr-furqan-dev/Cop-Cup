import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/app_colors.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_app_bar.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_container.dart';
import 'package:flutter_application_copcup/src/features/responsible/responsible_home/pages/responsible_stock.dart';
import 'package:flutter_application_copcup/src/features/responsible/responsible_order/pages/responsible_all_order_page.dart';
import 'package:flutter_application_copcup/src/features/responsible/responsible_order/pages/responsible_order_cancle_page.dart';
import 'package:flutter_application_copcup/src/features/responsible/responsible_order/pages/responsible_order_complete_page.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../provider/responsible_order_provider.dart';

class ResponsibleOrderPage extends StatefulWidget {
  ResponsibleOrderPage({super.key});

  @override
  State<ResponsibleOrderPage> createState() => _ResponsibleOrderPageState();
}

class _ResponsibleOrderPageState extends State<ResponsibleOrderPage> {
  PageController pageController = PageController();

  @override
  Widget build(BuildContext context) {
    var m = MediaQuery.of(context).size;
    return Scaffold(
      appBar: CustomAppBar(
        title: 'Orders',
        onLeadingPressed: () {
          context.pop();
        },
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 12.0),
        child: Column(
          children: [
            Consumer<ResponsibleOrderProvider>(
              builder: (context, value, child) => CustomContainer(
                height: 50,
                width: double.infinity,
                borderRadius: 100,
                color: colorScheme(context).onSurface.withOpacity(.08),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: List.generate(3, (index) {
                    return CustomContainer(
                      onTap: () {
                        value.changeOrderIndexs(index);
                        pageController.jumpToPage(
                          value.orderIndex,
                        );
                      },
                      borderRadius: 100,
                      padding:
                          EdgeInsets.symmetric(horizontal: 20, vertical: 8.5),
                      color: value.orderIndex == index
                          ? colorScheme(context).secondary
                          : AppColor.orderBarColor.withOpacity(.00005),
                      child: Text(
                          index == 0
                              ? 'In Progress'
                              : index == 1
                                  ? 'Complected'
                                  : 'Canceled',
                          style: textTheme(context).bodyLarge?.copyWith(
                              color: value.orderIndex == index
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
              controller: pageController,
              physics: NeverScrollableScrollPhysics(),
              onPageChanged: (val) {},
              children: [
                ResponsibleAllOrderPage(),
                ResponsibleOrderCompletePage(),
                ResponsibleOrderCancelPage()
              ],
            ))
          ],
        ),
      ),
    );
  }
}
