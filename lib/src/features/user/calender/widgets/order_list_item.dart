import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_application_copcup/src/features/user/calender/widgets/order_item.dart';
import 'package:flutter_application_copcup/src/routes/go_router.dart';
import 'package:go_router/go_router.dart';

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
