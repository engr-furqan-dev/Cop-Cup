import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';

import 'package:flutter_application_copcup/src/models/food_item_model.dart';
import 'package:flutter_application_copcup/src/routes/go_router.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../common/widgets/custom_app_bar.dart';

class FoodItemDetailPage extends StatelessWidget {
  final FoodItemModel fooditem;

  const FoodItemDetailPage({super.key, required this.fooditem});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: AppLocalizations.of(context)!.manage_food_items,
        onLeadingPressed: () {
          Navigator.pop(context);
        },
        action: IconButton(
          onPressed: () {
            context.pushNamed(AppRoute.editFoodItemPage, extra: fooditem);
          },
          icon: Icon(Icons.edit),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 200,
              width: double.infinity,
              decoration: BoxDecoration(
                color: colorScheme(context).secondary,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Image.network(
                fooditem.image!,
                fit: BoxFit.cover,
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 15),
              child: Text(
                fooditem.name!,
                style: textTheme(context).titleLarge,
              ),
            ),
            Text(
              fooditem.description!,
              style: textTheme(context).titleSmall?.copyWith(
                  fontSize: 14,
                  color: colorScheme(context).onSurface.withOpacity(0.3)),
            ),
            SizedBox(
              height: 10,
            ),
            Row(
              children: [
                Text(
                  fooditem.price.toString(),
                  style: textTheme(context).bodyMedium?.copyWith(
                        color: colorScheme(context).primary,
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
                ),
                Spacer(),
                Text(
                  'Mon to Thu: 10:15 AM',
                  style: textTheme(context).bodyMedium?.copyWith(
                        color: colorScheme(context).onSurface.withOpacity(0.2),
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                      ),
                ),
              ],
            ),
            SizedBox(
              height: 60,
            ),
          ],
        ),
      ),
    );
  }
}
