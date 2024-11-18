import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_app_bar.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_buton.dart';
import 'package:flutter_application_copcup/src/features/user/calender/model/cart_model.dart';
import 'package:flutter_application_copcup/src/features/user/calender/widgets/custom_cart_card.dart';
import 'package:flutter_application_copcup/src/features/user/calender/widgets/dashed_divider.dart';
import 'package:flutter_application_copcup/src/routes/go_router.dart';
import 'package:go_router/go_router.dart';

class MyCartPage extends StatefulWidget {
  const MyCartPage({super.key});

  @override
  State<MyCartPage> createState() => _MyCartPageState();
}

class _MyCartPageState extends State<MyCartPage> {
  final List<CartItem> cartItems = [
    CartItem(
      title: 'Cream Chicken',
      subtitle: 'Donar Kebab',
      imageUrl:
          'https://satyamskitchen.com/wp-content/uploads/2021/03/Chicken-Karahi.jpg',
      price: '\$12.99',
      itemCode: 'UK9',
      quantity: ValueNotifier<int>(3),
    ),
    CartItem(
      title: 'BBQ Chicken',
      subtitle: 'Grilled',
      imageUrl:
          'https://www.skinnytaste.com/wp-content/uploads/2023/07/BBQ-Chicken-8.jpg',
      price: '\$15.50',
      itemCode: 'UK10',
      quantity: ValueNotifier<int>(4),
    ),
    CartItem(
      title: 'Chicken Wings',
      subtitle: 'Spicy Wings',
      imageUrl:
          'https://bakerbynature.com/wp-content/uploads/2015/02/Sweet-and-Spicy-Sriracha-Chicken-Wings-0-6.jpg',
      price: '\$8.99',
      itemCode: 'UK11',
      quantity: ValueNotifier<int>(6),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: "My Cart",
        onLeadingPressed: () {
          context.pop();
        },
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            ListView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemCount: cartItems.length,
              itemBuilder: (context, index) {
                return Dismissible(
                  key: UniqueKey(),
                  direction: DismissDirection.endToStart,
                  background: Container(
                    alignment: Alignment.centerRight,
                    color: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Container(
                      height: 109,
                      width: 90,
                      decoration: BoxDecoration(
                        color: colorScheme(context).error,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(
                        Icons.delete_outline,
                        color: colorScheme(context).surface,
                      ),
                    ),
                  ),
                  onDismissed: (direction) {},
                  child: CartItemCard(cartItem: cartItems[index]),
                );
              },
            ),
            SizedBox(
              height: 30,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Subtotal',
                    style: textTheme(context).titleSmall?.copyWith(
                        color: colorScheme(context).onSurface.withOpacity(0.3),
                        fontWeight: FontWeight.w500)),
                Text('\$58.96',
                    style: textTheme(context).titleSmall?.copyWith(
                        color: colorScheme(context).onSurface.withOpacity(0.3),
                        fontWeight: FontWeight.w500)),
              ],
            ),
            const SizedBox(height: 10),
            DashedDivider(),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Delivery',
                    style: textTheme(context).titleSmall?.copyWith(
                        color: colorScheme(context).onSurface.withOpacity(0.3),
                        fontWeight: FontWeight.w500)),
                Text('\$3.59',
                    style: textTheme(context).titleSmall?.copyWith(
                        color: colorScheme(context).onSurface.withOpacity(0.3),
                        fontWeight: FontWeight.w500)),
              ],
            ),
            const SizedBox(height: 10),
            DashedDivider(),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Total',
                    style: textTheme(context).titleSmall?.copyWith(
                        color: colorScheme(context).onSurface,
                        fontWeight: FontWeight.w500)),
                Text('\$62.55',
                    style: textTheme(context).titleSmall?.copyWith(
                        color: colorScheme(context).onSurface,
                        fontWeight: FontWeight.w500)),
              ],
            ),
            const SizedBox(height: 60),
            CustomButton(
              iconColor: colorScheme(context).primary,
              arrowCircleColor: colorScheme(context).surface,
              text: 'Check Out',
              backgroundColor: colorScheme(context).primary,
              onPressed: () {
                context.pushNamed(AppRoute.checkOutPage);
              },
            ),
          ],
        ),
      ),
    );
  }
}
