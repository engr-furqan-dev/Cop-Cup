import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_application_copcup/src/features/user/calender/model/cart_model.dart';

class CartItemCard extends StatelessWidget {
  final CartItem cartItem;

  const CartItemCard({required this.cartItem});

  @override
  Widget build(BuildContext context) {
    final ValueNotifier<int> quantity = ValueNotifier<int>(0);
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(15),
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
        children: [
          CircleAvatar(
            radius: 25,
            backgroundImage: NetworkImage(cartItem.imageUrl),
          ),
          const SizedBox(width: 7),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  cartItem.title,
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      color: Theme.of(context).colorScheme.onSurface,
                      fontWeight: FontWeight.w700),
                ),
                Text(
                  cartItem.subtitle,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Theme.of(context)
                          .colorScheme
                          .onSurface
                          .withOpacity(0.4),
                      fontWeight: FontWeight.w400),
                ),
              ],
            ),
          ),
          Column(
            children: [
              Text(
                cartItem.price,
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    color: Theme.of(context).colorScheme.primary,
                    fontWeight: FontWeight.w700),
              ),
              Text(
                'Item: ${cartItem.itemCode}',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Theme.of(context)
                        .colorScheme
                        .onSurface
                        .withOpacity(0.4),
                    fontWeight: FontWeight.w400),
              ),
              const SizedBox(height: 5),
              Row(
                children: [
                  const SizedBox(width: 4),
                  Container(
                    height: 26,
                    width: 28,
                    decoration: BoxDecoration(
                      color: colorScheme(context).onSurface.withOpacity(0.3),
                      borderRadius: BorderRadius.circular(9),
                    ),
                    child: Center(
                      child: GestureDetector(
                        onTap: () {
                          if (quantity.value > 1) {
                            quantity.value -= 1;
                          }
                        },
                        child: Icon(
                          Icons.remove,
                          color: colorScheme(context).primary,
                          size: 15,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 5),
                  ValueListenableBuilder<int>(
                    valueListenable: quantity,
                    builder: (context, value, _) {
                      return Text(
                        value.toString().padLeft(1, '0'), // Ensures "03" format
                        style: textTheme(context).bodyLarge?.copyWith(
                              color: colorScheme(context).onSurface,
                              fontWeight: FontWeight.w600,
                            ),
                      );
                    },
                  ),
                  SizedBox(width: 7),
                  Container(
                    height: 26,
                    width: 28,
                    decoration: BoxDecoration(
                      color: colorScheme(context).primary,
                      borderRadius: BorderRadius.circular(9),
                    ),
                    child: Center(
                      child: GestureDetector(
                        onTap: () {
                          quantity.value += 1;
                        },
                        child: Icon(
                          Icons.add,
                          color: colorScheme(context).surface,
                          size: 15,
                        ),
                      ),
                    ),
                  )
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
