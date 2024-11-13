import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/app_colors.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_app_bar.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_container.dart';
import 'package:flutter_application_copcup/src/features/seller/home/model/stock_model.dart';
import 'package:flutter_application_copcup/src/features/seller/home/provider/seller_home_provider.dart';
import 'package:flutter_application_copcup/src/routes/go_router.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../../common/widgets/custom_buton.dart';

class ResponsibleCategoryPage extends StatelessWidget {
  const ResponsibleCategoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: CustomAppBar(
          title: 'All Categories',
          onLeadingPressed: () {
            Navigator.pop(context);
          },
        ),
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 15.0),
          child: Column(
            children: [
              Expanded(
                child: GridView.builder(
                  itemCount: categoryList.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 4, childAspectRatio: 0.8),
                  itemBuilder: (context, index) => Column(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Consumer<SellerHomeProvider>(
                            builder: (context, value, child) => CustomContainer(
                              height: 73,
                              onTap: () {
                                value.selectedCategory(index);
                              },
                              width: 75,
                              borderRadius: 5,
                              color: value.categoryIndex == index
                                  ? colorScheme(context).secondary
                                  : AppColor.categoryColor,
                              child: Center(
                                child: Image.asset(
                                  categoryList[index].image,
                                  height: 50,
                                ),
                              ),
                            ),
                          ),
                          Text(
                            categoryList[index].name,
                            style: textTheme(context).labelLarge?.copyWith(
                                letterSpacing: 0.2,
                                fontSize: 12,
                                color: colorScheme(context).onSurface),
                          )
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              CustomButton(
                height: 55,
                iconColor: colorScheme(context).secondary,
                backgroundColor: colorScheme(context).secondary,
                text: 'Add Category',
                onPressed: () {
                  final selectedCategoryIndex =
                      context.read<SellerHomeProvider>().categoryIndex;
                  if (selectedCategoryIndex != -1) {
                    context.pushNamed(
                      AppRoute.responsibleManageCategoryPage,
                      extra: categoryList[selectedCategoryIndex],
                    );
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                          backgroundColor: colorScheme(context).error,
                          content: Text("Please select a category first")),
                    );
                  }
                },
              ),
              SizedBox(
                height: 40,
              )
            ],
          ),
        ));
  }
}
