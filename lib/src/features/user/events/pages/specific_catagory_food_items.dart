// ignore_for_file: override_on_non_overriding_member
import 'dart:developer';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/app_colors.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_container.dart';
import 'package:flutter_application_copcup/src/common/widgets/app_bar/app_bar.dart';
import 'package:flutter_application_copcup/src/features/responsible/add_food_catagory/controller/add_food_catagory_controller.dart';
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';

class SpecificCatagoryFoodItems extends StatefulWidget {
  const SpecificCatagoryFoodItems({super.key});

  @override
  State<SpecificCatagoryFoodItems> createState() =>
      _SpecificCatagoryFoodItemsState();
}

class _SpecificCatagoryFoodItemsState extends State<SpecificCatagoryFoodItems> {
  TextEditingController searchController = TextEditingController();

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider =
          Provider.of<FoodCatagoryController>(context, listen: false);
      provider.getFoodCategoryFoodItems(
          provider.foodCategoryList.first.id.toString());
    });
    super.initState();
  }
  // @override
  // void initState() {
  //   WidgetsBinding.instance.addPostFrameCallback((_) {
  //     getFoodCategoryFoodItems();
  //   });
  //   super.initState();
  // }

  // getFoodCategoryFoodItems() async {
  //   final provider =
  //       Provider.of<FoodCatagoryController>(context, listen: false);
  //   await provider.getFoodCategoryFoodItems(
  //       provider.foodCategoryList.first.id.toString());
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: ResponsibleAppBar(
        title: 'ALL Food Items',
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 15.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Food Items',
              style: textTheme(context).labelLarge?.copyWith(
                  letterSpacing: 0.2,
                  fontSize: 16,
                  color: colorScheme(context).onSurface),
            ),
            SizedBox(
              height: 25,
            ),
            Consumer<FoodCatagoryController>(
                builder: (context, provider, child) {
              int length = provider.foodResponseList.length;
              if (provider.isFoodCategoryFoodItemLoading) {
                return Shimmer.fromColors(
                  baseColor: Colors.grey[300]!,
                  highlightColor: Colors.grey[100]!,
                  child: Container(
                    color: Colors.grey[300],
                  ),
                );
              }
              return GridView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: provider.foodResponseList.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisExtent: 155,
                      mainAxisSpacing: 12,
                      crossAxisSpacing: 10),
                  itemBuilder: (context, index) {
                    final foodItem = provider.foodResponseList[index];
                    if (provider.foodResponseList.isEmpty) {
                      return Center(
                        child: Text("No Food Item Found"),
                      );
                    }

                    return Stack(
                      children: [
                        CustomContainer(
                          onTap: () async {
                            log('Image-----${foodItem.foodItems.first.image}');
                          },
                          height: 235,
                          color: colorScheme(context).surface,
                          boxShadow: [
                            BoxShadow(
                                color: colorScheme(context)
                                    .onSurface
                                    .withOpacity(.25),
                                offset: Offset(0, 1),
                                blurRadius: 2)
                          ],
                          width: 235,
                          borderColor: AppColor.appGreyColor.withOpacity(.02),
                          borderRadius: 24,
                          child: Column(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.vertical(
                                    top: Radius.circular(24)),
                                child: CachedNetworkImage(
                                  imageUrl: '${foodItem.foodItems.first.image}',
                                  width: double.infinity,
                                  height: 100,
                                  fit: BoxFit.cover,
                                  placeholder: (context, url) =>
                                      Shimmer.fromColors(
                                    baseColor: Colors.grey[300]!,
                                    highlightColor: Colors.grey[100]!,
                                    child: Container(
                                      color: Colors.grey[300],
                                      width: double.infinity,
                                      height: 100,
                                    ),
                                  ),
                                  errorWidget: (context, url, error) =>
                                      Icon(Icons.error),
                                ),
                              ),
                              CustomContainer(
                                padding: EdgeInsets.symmetric(
                                    vertical: 5, horizontal: 8),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          "${foodItem.foodItems.first.name}",
                                          style: textTheme(context)
                                              .bodyMedium
                                              ?.copyWith(
                                                  color: colorScheme(context)
                                                      .onSurface,
                                                  fontWeight: FontWeight.w600,
                                                  fontSize: 12),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              Padding(
                                padding: EdgeInsets.symmetric(horizontal: 8.0),
                                child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceEvenly,
                                    children: [
                                      Text(
                                        '${foodItem.foodItems.first.price}',
                                        style: textTheme(context)
                                            .bodyMedium
                                            ?.copyWith(
                                              color:
                                                  colorScheme(context).primary,
                                              fontSize: 12,
                                              fontWeight: FontWeight.w700,
                                            ),
                                      ),
                                    ]),
                              )
                            ],
                          ),
                        ),
                      ],
                    );
                  });
            }),
            SizedBox(
              height: 25,
            )
          ],
        ),
      ),
    );
  }
}
