import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/app_images.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_app_bar.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_buton.dart';
import 'package:flutter_application_copcup/src/routes/go_router.dart';
import 'package:go_router/go_router.dart';

import '../../../../common/widgets/custom_textfield.dart';

class AddNewCard extends StatefulWidget {
  const AddNewCard({super.key});

  @override
  State<AddNewCard> createState() => _AddNewCardState();
}

class _AddNewCardState extends State<AddNewCard> {
  final cardNumber = TextEditingController();
  final cardHolderName = TextEditingController();
  final expiryDate = TextEditingController();
  final cvv = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: "Add New Card",
        onLeadingPressed: () {
          context.pop();
        },
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(30),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    colorScheme(context).primary,
                    colorScheme(context).primary.withOpacity(0.7)
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Current Balance',
                        style: textTheme(context).bodyLarge?.copyWith(
                            color:
                                colorScheme(context).surface.withOpacity(0.4),
                            fontWeight: FontWeight.w500),
                      ),
                      Image.asset(
                        AppImages.cardImage,
                        height: 40,
                        width: 50,
                      ),
                    ],
                  ),
                  SizedBox(height: 8),
                  Text(
                    '\$5,750.20',
                    style: textTheme(context).headlineLarge?.copyWith(
                        color: colorScheme(context).surface.withOpacity(0.6),
                        fontWeight: FontWeight.w500),
                  ),
                  SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '5282 3456 7890 1289',
                        style: textTheme(context).bodyLarge?.copyWith(
                            color:
                                colorScheme(context).surface.withOpacity(0.4),
                            fontWeight: FontWeight.w500),
                      ),
                      Text(
                        '09/25',
                        style: textTheme(context).bodyLarge?.copyWith(
                            color:
                                colorScheme(context).onSurface.withOpacity(0.4),
                            fontWeight: FontWeight.w500),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            CustomTextFormField(
              hint: 'Card Number',
              autoValidateMode: AutovalidateMode.onUserInteraction,
              validationType: ValidationType.name,
              borderRadius: 12,
              hintColor: colorScheme(context).onSurface.withOpacity(0.8),
              controller: cardNumber,
              filled: true,
              fillColor: colorScheme(context).surface,
              borderColor: colorScheme(context).onSurface.withOpacity(.10),
              height: 70,
              focusBorderColor: colorScheme(context).onSurface.withOpacity(.10),
              contentPadding:
                  EdgeInsets.symmetric(vertical: 20, horizontal: 10),
              isDense: true,
            ),
            const SizedBox(height: 15),
            CustomTextFormField(
              hint: 'Card Holder Name',
              autoValidateMode: AutovalidateMode.onUserInteraction,
              validationType: ValidationType.name,
              borderRadius: 12,
              hintColor: colorScheme(context).onSurface.withOpacity(0.8),
              controller: cardHolderName,
              filled: true,
              fillColor: colorScheme(context).surface,
              borderColor: colorScheme(context).onSurface.withOpacity(.10),
              height: 70,
              focusBorderColor: colorScheme(context).onSurface.withOpacity(.10),
              contentPadding:
                  EdgeInsets.symmetric(vertical: 20, horizontal: 10),
              isDense: true,
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: CustomTextFormField(
                    hint: 'Expiry Date',
                    autoValidateMode: AutovalidateMode.onUserInteraction,
                    validationType: ValidationType.title,
                    borderRadius: 12,
                    hintColor: colorScheme(context).onSurface.withOpacity(0.8),
                    controller: expiryDate,
                    filled: true,
                    fillColor: colorScheme(context).surface,
                    borderColor:
                        colorScheme(context).onSurface.withOpacity(.10),
                    height: 70,
                    focusBorderColor:
                        colorScheme(context).onSurface.withOpacity(.10),
                    contentPadding:
                        EdgeInsets.symmetric(vertical: 20, horizontal: 10),
                    isDense: true,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: CustomTextFormField(
                    hint: 'CVV',
                    autoValidateMode: AutovalidateMode.onUserInteraction,
                    validationType: ValidationType.number,
                    borderRadius: 12,
                    hintColor: colorScheme(context).onSurface.withOpacity(0.8),
                    controller: cvv,
                    filled: true,
                    fillColor: colorScheme(context).surface,
                    borderColor:
                        colorScheme(context).onSurface.withOpacity(.10),
                    height: 70,
                    focusBorderColor:
                        colorScheme(context).onSurface.withOpacity(.10),
                    contentPadding:
                        EdgeInsets.symmetric(vertical: 20, horizontal: 10),
                    isDense: true,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 90),
            CustomButton(
              iconColor: colorScheme(context).primary,
              arrowCircleColor: colorScheme(context).surface,
              text: 'Add Card',
              backgroundColor: colorScheme(context).primary,
              onPressed: () {},
            ),
          ],
        ),
      ),
    );
  }
}
