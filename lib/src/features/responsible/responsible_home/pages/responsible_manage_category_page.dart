import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/app_images.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_application_copcup/src/routes/go_router.dart';
import 'package:go_router/go_router.dart';

import '../../../../common/widgets/custom_app_bar.dart';
import '../../../../common/widgets/custom_buton.dart';
import 'package:flutter_application_copcup/src/features/seller/home/model/stock_model.dart'; // Import CategoryModel

class ResponsibleManageCategoryPage extends StatelessWidget {
  final CategoryModel category;

  const ResponsibleManageCategoryPage({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: 'Manage Category',
        onLeadingPressed: () {
          Navigator.pop(context);
        },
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
              child: Image.asset(category.image),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 15),
              child: Text(
                category.name,
                style: textTheme(context).titleLarge,
              ),
            ),
            Text(
              'We prioritize your privacy and are committed to protecting your personal information. Our app collects data in accordance with our Privacy Policy, which details how we gather, use, and safeguard your information. By using the app, you consent to our data practices, including the use of cookies and tracking technologies to enhance your user experience.',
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
                  '\$25.00',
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
            CustomButton(
              height: 55,
              iconColor: colorScheme(context).secondary,
              backgroundColor: colorScheme(context).secondary,
              text: 'Delete Category',
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                  content: Text("Category deleted, add a new one."),
                  backgroundColor: colorScheme(context).secondary,
                ));
                context.pushNamed(AppRoute.responsibleAddCategoryPage);
              },
            ),
          ],
        ),
      ),
    );
  }
}
