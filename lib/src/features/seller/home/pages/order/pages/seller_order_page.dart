import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/app_colors.dart';
import 'package:flutter_application_copcup/src/common/constants/app_images.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_app_bar.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_container.dart';
import 'package:flutter_application_copcup/src/features/seller/home/pages/order/model/order_model.dart';
import 'package:flutter_application_copcup/src/features/seller/home/pages/order/pages/seller_all_order_page.dart';
import 'package:flutter_application_copcup/src/features/seller/home/pages/order/pages/seller_order_cancle_page.dart';
import 'package:flutter_application_copcup/src/features/seller/home/pages/order/pages/seller_order_complete_page.dart';
import 'package:flutter_application_copcup/src/features/seller/home/pages/order/provider/seller_order_provider.dart';
import 'package:provider/provider.dart';

class SellerOrderPage extends StatelessWidget {
  SellerOrderPage({super.key});
  PageController pageController = PageController();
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
                        pageController.jumpToPage(
                          value.orderIndexs,
                        );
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
              controller: pageController,
              physics: NeverScrollableScrollPhysics(),
              onPageChanged: (val) {},
              children: [
                SellerAllOrderPage(),
                SellerOrderCompletePage(),
                SellerOrderCanclePage()
              ],
            ))
          ],
        ),
      ),
    );
  }
}
