import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/app_images.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_application_copcup/src/common/constants/static_data.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_app_bar.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_buton.dart';
import 'package:flutter_application_copcup/src/core/api_end_points.dart';
import 'package:flutter_application_copcup/src/features/seller/coupons/controller/coupon_controller.dart';
import 'package:flutter_application_copcup/src/features/user/calender/widgets/dashed_divider.dart';
import 'package:flutter_application_copcup/src/features/user/cart/controller/cart_controller.dart';
import 'package:flutter_application_copcup/src/features/user/payment/controller/payment_controller.dart';

import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';

class CheckOutPage extends StatefulWidget {
  const CheckOutPage({super.key});

  @override
  State<CheckOutPage> createState() => _CheckOutPageState();
}

class _CheckOutPageState extends State<CheckOutPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _couponController = TextEditingController();

  @override
  void dispose() {
    _couponController.dispose();
    super.dispose();
  }

  // final List<CartItem> cartItems = [
  //   CartItem(
  //     title: 'Cream Chicken',
  //     subtitle: 'Donar Kebab',
  //     imageUrl:
  //         'https://satyamskitchen.com/wp-content/uploads/2021/03/Chicken-Karahi.jpg',
  //     price: '\$12.99',
  //     itemCode: 'UK9',
  //     quantity: ValueNotifier<int>(3),
  //   ),
  //   CartItem(
  //     title: 'BBQ Chicken',
  //     subtitle: 'Grilled',
  //     imageUrl:
  //         'https://www.skinnytaste.com/wp-content/uploads/2023/07/BBQ-Chicken-8.jpg',
  //     price: '\$15.50',
  //     itemCode: 'UK10',
  //     quantity: ValueNotifier<int>(2),
  //   ),
  // ];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      getAllCart();
    });
  }

  getAllCart() async {
    final provider = Provider.of<CartController>(context, listen: false);
    await provider.getAllCarts(context: context);
  }

  double subTotal = 0;
  double price = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: "Checkout",
        onLeadingPressed: () {
          context.pop();
        },
      ),
      body: Consumer<CartController>(
        builder: (context, provider, child) {
          if (provider.cartItemList.isEmpty)
            return Center(
              child: Text("No Item in Cart"),
            );

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Stack(children: [
                    ClipRRect(
                      child: CachedNetworkImage(
                        imageUrl:
                            "${ApiEndpoints.baseImageUrl}${provider.cartItemList.first.foodItem.event!.image}",
                        errorWidget: (context, url, error) => Container(
                          color: colorScheme(context).surface,
                        ),
                        placeholder: (context, url) => Shimmer.fromColors(
                            child: Container(
                              height: 120,
                              width: double.infinity,
                            ),
                            baseColor: colorScheme(context).surface,
                            highlightColor: Colors.white),
                        height: 120,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                    Positioned(
                      top: 20,
                      child: Center(
                          child: Stack(children: [
                        Container(
                          height: 90,
                          width: 100,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border:
                                Border.all(color: colorScheme(context).primary),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              CircleAvatar(
                                radius: 40,
                                backgroundImage: NetworkImage(
                                  'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSwRPWpO-12m19irKlg8znjldmcZs5PO97B6A&s',
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 12),
                      ])),
                    ),
                    Positioned(
                      top: 40,
                      left: 110,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                              provider
                                  .cartItemList.first.foodItem.event!.eventName,
                              // : 'Cultural Event',
                              style: textTheme(context)
                                  .headlineMedium
                                  ?.copyWith(
                                      color: colorScheme(context).surface,
                                      fontWeight: FontWeight.w600)),
                        ],
                      ),
                    ),
                  ]),
                  const SizedBox(height: 16),
                  Text('Information',
                      style: textTheme(context).bodyLarge?.copyWith(
                          color: colorScheme(context).onSurface,
                          fontWeight: FontWeight.w600)),
                  const SizedBox(height: 4),
                  Text(
                      provider.cartItemList.first.foodItem.event!.description ??
                          'Lorem ipsum is a placeholder text commonly used in the design and publishing industry. '
                              'It helps to fill a space on a page to give an idea of how the final text will look.',
                      style: textTheme(context).labelSmall?.copyWith(
                          color: colorScheme(context).onSurface,
                          fontSize: 10,
                          fontWeight: FontWeight.w500)),
                  const SizedBox(height: 20),

                  // !
                  ListView.builder(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: provider.cartItemList.length,
                    itemBuilder: (context, index) {
                      final food = provider.cartItemList[index].foodItem;
                      final ValueNotifier<int> quantity = ValueNotifier<int>(
                          provider.cartItemList[index].quantity);
                      price = quantity.value * food.price!;

                      subTotal += price;
                      print(price);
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
                        onDismissed: (direction) {
                          provider.removeFromCart(
                              productId: provider.cartItemList[index].id,
                              context: context);
                        },
                        child: Container(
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
                                backgroundImage: NetworkImage(
                                    '${ApiEndpoints.baseImageUrl}${food.image}'),
                              ),
                              const SizedBox(width: 7),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      food.name!,
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleSmall
                                          ?.copyWith(
                                              color: Theme.of(context)
                                                  .colorScheme
                                                  .onSurface,
                                              fontWeight: FontWeight.w700),
                                    ),
                                    Text(
                                      food.description!,
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodySmall
                                          ?.copyWith(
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
                                    price.toStringAsFixed(2),
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleSmall
                                        ?.copyWith(
                                            color: Theme.of(context)
                                                .colorScheme
                                                .primary,
                                            fontWeight: FontWeight.w700),
                                  ),
                                  Text(
                                    'Item Id: ${food.id}',
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodySmall
                                        ?.copyWith(
                                            color: Theme.of(context)
                                                .colorScheme
                                                .onSurface
                                                .withOpacity(0.4),
                                            fontWeight: FontWeight.w400),
                                  ),
                                  const SizedBox(height: 5),
                                  Text(
                                    'Quantity: ${quantity.value}',
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodySmall
                                        ?.copyWith(
                                            color: Theme.of(context)
                                                .colorScheme
                                                .onSurface
                                                .withOpacity(0.4),
                                            fontWeight: FontWeight.w400),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),

                  //!

                  const SizedBox(height: 20),
                  Row(
                    children: [
                      Expanded(
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey.withOpacity(0.3),
                                spreadRadius: 2,
                                blurRadius: 5,
                                offset: Offset(0, 3),
                              ),
                            ],
                          ),
                          child: TextFormField(
                            controller: _couponController,
                            autovalidateMode:
                                AutovalidateMode.onUserInteraction,
                            decoration: InputDecoration(
                              contentPadding: EdgeInsets.all(12),
                              prefixIcon: Image.asset(
                                AppImages.cuponImage,
                                height: 20,
                                width: 10,
                              ),
                              hintText: 'Apply Coupon',
                              hintStyle: textTheme(context).bodyLarge?.copyWith(
                                    color: colorScheme(context)
                                        .onSurface
                                        .withOpacity(0.5),
                                    fontWeight: FontWeight.w500,
                                  ),
                              border: InputBorder.none,
                            ),
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Please enter a coupon code';
                              }
                              return null;
                            },
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Consumer<CouponController>(
                        builder: (context, provider, child) => ElevatedButton(
                          onPressed: () {
                            if (_formKey.currentState?.validate() ?? false) {
                              final couponCode = _couponController.text.trim();
                              // !provider.cartItemList.first.foodItem
                              provider.validateCoupon(
                                context: context,
                                couponCode: couponCode,
                                sellerID: StaticData.userId,
                              );
                            }
                          },
                          child: Text(
                            'Apply',
                            style: textTheme(context).bodyLarge?.copyWith(
                                color: colorScheme(context).surface,
                                fontWeight: FontWeight.w500),
                          ),
                          style: ElevatedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(
                                vertical: 14, horizontal: 24),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                            backgroundColor: colorScheme(context).primary,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Subtotal',
                          style: textTheme(context).titleSmall?.copyWith(
                              color: colorScheme(context)
                                  .onSurface
                                  .withOpacity(0.3),
                              fontWeight: FontWeight.w500)),
                      Text('\$${provider.subTotal.toStringAsFixed(2)}',
                          style: textTheme(context).titleSmall?.copyWith(
                              color: colorScheme(context)
                                  .onSurface
                                  .withOpacity(0.3),
                              fontWeight: FontWeight.w500)),
                    ],
                  ),

                  const SizedBox(height: 10),
                  DashedDivider(),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Delivery',
                          style: textTheme(context).titleSmall?.copyWith(
                              color: colorScheme(context)
                                  .onSurface
                                  .withOpacity(0.3),
                              fontWeight: FontWeight.w500)),
                      Text(
                          '\$${provider.deliveryCharges == null ? 0 : provider.deliveryCharges!.toStringAsFixed(2)}',
                          style: textTheme(context).titleSmall?.copyWith(
                              color: colorScheme(context)
                                  .onSurface
                                  .withOpacity(0.3),
                              fontWeight: FontWeight.w500))
                    ],
                  ),
                  const SizedBox(height: 10),
                  DashedDivider(),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Total',
                          style: textTheme(context).titleSmall?.copyWith(
                              color: colorScheme(context).onSurface,
                              fontWeight: FontWeight.w500)),
                      Text(
                          '\$${provider.subTotal + (provider.deliveryCharges == null ? 0.0 : provider.deliveryCharges!)}',
                          style: textTheme(context).titleSmall?.copyWith(
                              color: colorScheme(context).onSurface,
                              fontWeight: FontWeight.w500)),
                    ],
                  ),
                  const SizedBox(height: 30),
                  Consumer<PaymentController>(
                    builder: (context, paymentProvider, child) => CustomButton(
                      iconColor: colorScheme(context).primary,
                      arrowCircleColor: colorScheme(context).surface,
                      text: 'Pay Now',
                      backgroundColor: colorScheme(context).primary,
                      onPressed: () {
                        paymentProvider.makePayment(
                          context: context,
                          orderId: provider.cart!.id,
                          coupanCode: _couponController.text,
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  void _validateCoupon() {
    if (_formKey.currentState?.validate() ?? false) {
      // If the input is valid, proceed with applying the coupon
      print("Coupon Applied: ${_couponController.text}");
    } else {
      // If validation fails, show a message or handle accordingly
      print("Coupon validation failed");
    }
  }
}
