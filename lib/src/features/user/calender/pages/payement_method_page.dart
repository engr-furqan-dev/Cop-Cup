import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/app_images.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_app_bar.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_buton.dart';
import 'package:flutter_application_copcup/src/features/user/calender/provider/radio_provider.dart';
import 'package:flutter_application_copcup/src/routes/go_router.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class PayementMethod extends StatefulWidget {
  const PayementMethod({super.key});

  @override
  State<PayementMethod> createState() => _PayementMethodState();
}

class _PayementMethodState extends State<PayementMethod> {
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: CustomAppBar(
        title: "Select Payment Method",
        onLeadingPressed: () {
          context.pop();
        },
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            PaymentOption(
              image: AppImages.masterCardImage,
              title: 'Master Card 4434',
              value: 'Master Card 4434',
            ),
            PaymentOption(
              image: AppImages.payPalImage,
              title: 'Paypal',
              value: 'Paypal',
            ),
            PaymentOption(
              image: AppImages.googleImage,
              title: 'Google Pay',
              value: 'GooglePay',
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Radio<String>(
                  value: 'ReceiveBill',
                  groupValue: context
                      .watch<PaymentMethodProvider>()
                      .selectedPaymentMethod,
                  onChanged: (value) {
                    context
                        .read<PaymentMethodProvider>()
                        .selectPaymentMethod(value);
                  },
                  activeColor: Colors.purple,
                ),
                Text(
                  'Receive the bill by mail',
                  style: textTheme(context).titleMedium?.copyWith(
                      color: colorScheme(context).onSurface,
                      fontWeight: FontWeight.w500),
                ),
              ],
            ),
            const Spacer(),
            Column(
              children: [
                CustomButton(
                  iconColor: colorScheme(context).primary,
                  arrowCircleColor: colorScheme(context).surface,
                  text: 'Pay Now',
                  backgroundColor: colorScheme(context).primary,
                  onPressed: () {
                    showDialog(
                        context: context,
                        builder: (BuildContext context) {
                          return Dialog(
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(20.0)),
                            child: Container(
                              height: 450,
                              width: 450,
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Center(
                                    child: Image.asset(
                                      AppImages.successOtpImage,
                                      height: 142,
                                      width: 139,
                                    ),
                                  ),
                                  Text(
                                    "Congratulations",
                                    style: textTheme(context)
                                        .titleLarge
                                        ?.copyWith(
                                            color: colorScheme(context)
                                                .onSurface
                                                .withOpacity(0.8),
                                            fontSize: 24,
                                            fontWeight: FontWeight.w600),
                                  ),
                                  SizedBox(
                                    height: 20,
                                  ),
                                  Text(
                                    "You Have Successfully Placed order party",
                                    style: textTheme(context)
                                        .bodySmall
                                        ?.copyWith(
                                            color: colorScheme(context)
                                                .onSurface
                                                .withOpacity(0.8),
                                            fontWeight: FontWeight.w700),
                                  ),
                                  Text(
                                    " with Friends enjoy event!.",
                                    style: textTheme(context)
                                        .bodySmall
                                        ?.copyWith(
                                            color: colorScheme(context)
                                                .onSurface
                                                .withOpacity(0.8),
                                            fontWeight: FontWeight.w700),
                                  ),
                                  SizedBox(
                                    height: 20,
                                  ),
                                  SizedBox(
                                    width: size.width * 0.7,
                                    height: size.height * 0.08,
                                    child: ElevatedButton(
                                      onPressed: () {
                                        context
                                            .pushNamed(AppRoute.trackOrderPage);
                                      },
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor:
                                            colorScheme(context).primary,
                                        shape: RoundedRectangleBorder(
                                          side: BorderSide(
                                              color:
                                                  colorScheme(context).primary),
                                          borderRadius:
                                              BorderRadius.circular(30.0),
                                        ),
                                      ),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          SizedBox(
                                            width: 5,
                                          ),
                                          Text('Track Order',
                                              style: textTheme(context)
                                                  .bodySmall
                                                  ?.copyWith(
                                                      color:
                                                          colorScheme(context)
                                                              .surface,
                                                      fontWeight:
                                                          FontWeight.w600)),
                                          CircleAvatar(
                                            radius: 15,
                                            backgroundColor:
                                                colorScheme(context).surface,
                                            child: Icon(
                                              Icons.arrow_forward,
                                              color:
                                                  colorScheme(context).primary,
                                              size: 15.0,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    height: 20,
                                  ),
                                  SizedBox(
                                    width: size.width * 0.7,
                                    height: size.height * 0.08,
                                    child: ElevatedButton(
                                      onPressed: () {
                                        context.pushNamed(
                                            AppRoute.userBottomNavBar);
                                      },
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor:
                                            colorScheme(context).surface,
                                        shape: RoundedRectangleBorder(
                                          side: BorderSide(
                                              color:
                                                  colorScheme(context).primary),
                                          borderRadius:
                                              BorderRadius.circular(30.0),
                                        ),
                                      ),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          SizedBox(
                                            width: 5,
                                          ),
                                          Text('Go to home',
                                              style: textTheme(context)
                                                  .bodySmall
                                                  ?.copyWith(
                                                      color:
                                                          colorScheme(context)
                                                              .primary,
                                                      fontWeight:
                                                          FontWeight.w600)),
                                          CircleAvatar(
                                            radius: 15,
                                            backgroundColor:
                                                colorScheme(context).primary,
                                            child: Icon(
                                              Icons.arrow_forward,
                                              color:
                                                  colorScheme(context).surface,
                                              size: 15.0,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        });
                  },
                ),
                SizedBox(
                  height: 10,
                ),
                SizedBox(
                  width: double.infinity,
                  height: size.height * 0.08,
                  child: ElevatedButton(
                    onPressed: () {
                      context.pushNamed(AppRoute.addNewCardPage);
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
                        Text('Add New Card',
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
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class PaymentOption extends StatelessWidget {
  final String image;
  final String title;

  final String value;

  const PaymentOption({
    required this.value,
    required this.image,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    final selectedPaymentMethod =
        context.watch<PaymentMethodProvider>().selectedPaymentMethod;
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            spreadRadius: 2,
            blurRadius: 5,
          ),
        ],
      ),
      child: Row(
        children: [
          Image.asset(image),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              title,
              style: textTheme(context).titleMedium?.copyWith(
                  color: colorScheme(context).onSurface,
                  fontWeight: FontWeight.w500),
            ),
          ),
          Radio<String>(
            value: value,
            groupValue: selectedPaymentMethod,
            onChanged: (newValue) {
              context
                  .read<PaymentMethodProvider>()
                  .selectPaymentMethod(newValue);
            },
            activeColor: Colors.purple,
          ),
        ],
      ),
    );
  }
}
