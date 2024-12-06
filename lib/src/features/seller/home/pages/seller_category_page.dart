import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/app_colors.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_app_bar.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_container.dart';
import 'package:flutter_application_copcup/src/features/responsible/add_food_catagory/controller/add_food_catagory_controller.dart';

import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';

class SellerCategoryPage extends StatefulWidget {
  const SellerCategoryPage({super.key});

  @override
  State<SellerCategoryPage> createState() => _SellerCategoryPageState();
}

class _SellerCategoryPageState extends State<SellerCategoryPage> {
  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      getFoodCategory();
    });
    super.initState();
  }

  getFoodCategory() async {
    final provider =
        Provider.of<FoodCatagoryController>(context, listen: false);
    await provider.getFoodCategoryList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: CustomAppBar(
          title: "All Catagories",
          onLeadingPressed: () {
            context.pop();
          },
        ),
        body: Padding(
            padding: EdgeInsets.symmetric(horizontal: 15.0),
            child: Consumer<FoodCatagoryController>(
                builder: (context, provider, child) {
              if (provider.isFoodCategoryLoading) {
                return Center(
                  child: CircularProgressIndicator(),
                );
              }

              return GridView.builder(
                  itemCount: provider.foodCategoryList.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 4, childAspectRatio: 0.8),
                  itemBuilder: (context, index) {
                    final category = provider.foodCategoryList[index];
                    if (provider.foodCategoryList.isEmpty) {
                      return Center(
                        child: Text("No Category Found"),
                      );
                    }
                    return Column(
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            CustomContainer(
                              height: 73,
                              onTap: () async {
                                provider.selectCategory(category.categoryName!);
                                // final result = await context.pushNamed(
                                //   AppRoute.foodCatagoryDetailPage,
                                //   extra: category,
                                // );
                                // print(result);
                                // if (result == true) {
                                //   await provider.getFoodCategoryList();
                                // }
                              },
                              width: 79,
                              borderRadius: 5,
                              color: provider.selectedCategory ==
                                      category.categoryName
                                  ? colorScheme(context).secondary
                                  : AppColor.categoryColor,
                              child: CachedNetworkImage(
                                fit: BoxFit.cover,
                                imageUrl: "${category.image}",
                                width: double.infinity,
                                placeholder: (context, url) =>
                                    Shimmer.fromColors(
                                  baseColor: Colors.grey[300]!,
                                  highlightColor: Colors.grey[100]!,
                                  child: Container(
                                    color: Colors.grey[300],
                                  ),
                                ),
                                errorWidget: (context, url, error) =>
                                    Icon(Icons.error),
                              ),
                            ),
                            Text(
                              category.categoryName!,
                              style: textTheme(context).labelLarge?.copyWith(
                                  letterSpacing: 0.2,
                                  fontSize: 12,
                                  color: colorScheme(context).onSurface),
                            )
                          ],
                        )
                      ],
                    );
                  });
            })));
  }
}
