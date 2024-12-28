// ignore_for_file: deprecated_member_use

import 'dart:developer';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/app_images.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_application_copcup/src/features/responsible/add_event/controller/event_controller.dart';
import 'package:flutter_application_copcup/src/features/responsible/add_food_catagory/controller/add_food_catagory_controller.dart';
import 'package:flutter_application_copcup/src/features/user/home/provider/catagory_provider.dart';
import 'package:flutter_application_copcup/src/models/event_model.dart';
import 'package:flutter_application_copcup/src/routes/go_router.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';

class SpecificEventDetailPage extends StatefulWidget {
  final EventModel events;
  const SpecificEventDetailPage({super.key, required this.events});

  @override
  State<SpecificEventDetailPage> createState() =>
      _SpecificEventDetailPageState();
}

class _SpecificEventDetailPageState extends State<SpecificEventDetailPage> {
  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      getFoodCategory();
    });
    super.initState();
  }

  getFoodCategory() async {
    final provider = Provider.of<EventController>(context, listen: false);
    await provider.getSpecific(provider.eventList.first.id.toString());
    log('Length ------------${provider.specificEventFoodCatagoriesList.length}');
  }

  @override
  Widget build(BuildContext context) {
    final categoryProvider = Provider.of<CategoryProvider>(context);
    final size = MediaQuery.of(context).size;
    return Scaffold(
      body: Container(
        height: size.height,
        width: size.width,
        padding: EdgeInsets.only(top: 200),
        decoration: BoxDecoration(
          image: DecorationImage(
            image: NetworkImage(
              widget.events.image,
            ),
            fit: BoxFit.fill,
          ),
        ),
        child: Container(
          decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(20), topRight: Radius.circular(20))),
          child: SingleChildScrollView(
            scrollDirection: Axis.vertical,
            padding: const EdgeInsets.all(16.0),
            child:
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(
                widget.events.eventName,
                style: textTheme(context).headlineLarge?.copyWith(
                    color: colorScheme(context).onSurface,
                    fontSize: 28,
                    fontWeight: FontWeight.bold),
              ),
              SizedBox(
                height: 10,
              ),
              Row(
                children: [
                  SvgPicture.asset(
                    AppIcons.calenderActiveIcon,
                    height: 15,
                    width: 15,
                    color: colorScheme(context).onSurface,
                  ),
                  SizedBox(width: 5),
                  Text(
                    widget.events.days.toString(),
                    style: textTheme(context).titleSmall?.copyWith(
                        fontSize: 14,
                        color: colorScheme(context).onSurface.withOpacity(0.3),
                        fontWeight: FontWeight.w400),
                  ),
                ],
              ),
              Row(
                children: [
                  Icon(Icons.location_on, size: 16),
                  SizedBox(width: 5),
                  Text(
                    widget.events.address,
                    style: textTheme(context).titleMedium?.copyWith(
                        color: colorScheme(context).onSurface.withOpacity(0.5),
                        fontWeight: FontWeight.w600),
                  ),
                ],
              ),
              SizedBox(height: 5),
              Padding(
                padding: const EdgeInsets.only(left: 20),
                child: Text(
                  "5/7 Koljwa,01_Warsaw",
                  style: textTheme(context).titleSmall?.copyWith(
                      fontSize: 14,
                      color: colorScheme(context).onSurface.withOpacity(0.3),
                      fontWeight: FontWeight.w400),
                ),
              ),
              Text(
                "Description",
                style: textTheme(context).headlineLarge?.copyWith(
                    color: colorScheme(context).onSurface,
                    fontSize: 28,
                    fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 8),
              Text(
                widget.events.description,
                style: textTheme(context).titleSmall?.copyWith(
                    color: colorScheme(context).onSurface.withOpacity(0.5),
                    fontWeight: FontWeight.w400),
              ),
              SizedBox(height: 20),
              Text(
                "Food List",
                style: textTheme(context).headlineLarge?.copyWith(
                    color: colorScheme(context).onSurface,
                    fontSize: 28,
                    fontWeight: FontWeight.bold),
              ),
              SizedBox(
                height: 20,
              ),
              Consumer2<EventController, FoodCatagoryController>(
                builder: (context, provider, foodcatagory, child) {
                  if (provider.isSpecificEventFoodCatagoriesloading) {
                    return Center(
                      child: CircularProgressIndicator(),
                    );
                  }
                  if (provider.specificEventFoodCatagoriesList.isEmpty) {
                    return Center(child: Text("No Food Catagory found"));
                  }
                  return Container(
                    height: 110,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      itemCount:
                          provider.specificEventFoodCatagoriesList.length,
                      itemBuilder: (context, index) {
                        print(provider.specificEventFoodCatagoriesList);

                        final foodcategory =
                            provider.specificEventFoodCatagoriesList[index];
                        final foodCatagories =
                            foodcategory.foodCategories[index];
                        final isSelected = categoryProvider.selectedCategory ==
                            foodcategory.foodCategories.first.categoryName;

                        return GestureDetector(
                          onTap: () async {
                            final result = await context.pushNamed(
                              AppRoute.specificFoodCatagoryFoodItems,
                            );
                            print(result);
                            if (result == true) {
                              await foodcatagory.getFoodCategoryFoodItems(
                                  foodcatagory.foodCategoryList[index].id
                                      .toString());
                            }
                          },
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 2),
                            child: Column(
                              children: [
                                Container(
                                  height: 60,
                                  width: 60,
                                  decoration: BoxDecoration(
                                    color:
                                        Theme.of(context).colorScheme.surface,
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: isSelected
                                          ? Colors.purple
                                          : Colors.grey,
                                      width: 2,
                                    ),
                                  ),
                                  child: ClipOval(
                                    child: CachedNetworkImage(
                                      imageUrl:
                                          "${foodcategory.foodCategories.first.image}",
                                      height: double.infinity,
                                      width: double.infinity,
                                      fit: BoxFit.cover,
                                      placeholder: (context, url) =>
                                          Shimmer.fromColors(
                                        baseColor: Colors.grey[300]!,
                                        highlightColor: Colors.grey[100]!,
                                        child: Container(
                                          height: double.infinity,
                                          width: double.infinity,
                                          color: Colors.grey[300],
                                        ),
                                      ),
                                      errorWidget: (context, url, error) =>
                                          Icon(Icons.error),
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 5),
                                Text(
                                  foodcategory
                                          .foodCategories.first.categoryName ??
                                      '',
                                  style: TextStyle(
                                    fontSize: 10,
                                    fontWeight: isSelected
                                        ? FontWeight.bold
                                        : FontWeight.normal,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  );
                },
              ),
              SizedBox(
                height: 20,
              ),
            ]),
          ),
        ),
      ),
    );
  }
}

class FoodCategoryIcon extends StatelessWidget {
  final String label;
  final String imageurl;

  const FoodCategoryIcon({required this.label, required this.imageurl});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          height: 73,
          width: 79,
          decoration: BoxDecoration(
            border: Border.all(
              color: colorScheme(context).onSurface.withOpacity(0.3),
            ),
            shape: BoxShape.circle,
          ),
          child: Image.asset(
            imageurl,
            height: 20,
            width: 20,
          ),
        ),
        SizedBox(height: 5),
        Text(label, style: TextStyle(fontSize: 12)),
      ],
    );
  }
}

class FoodItemCard extends StatelessWidget {
  final String title;
  final double price;
  final String imageUrl;

  const FoodItemCard(
      {required this.title, required this.price, required this.imageUrl});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 140,
      padding: EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            spreadRadius: 2,
            blurRadius: 5,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(15),
            child: Image.network(imageUrl,
                height: 80, width: double.infinity, fit: BoxFit.cover),
          ),
          SizedBox(height: 8),
          Text(title,
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
          SizedBox(height: 4),
          Text("\$$price",
              style: TextStyle(
                  color: Colors.purple,
                  fontSize: 12,
                  fontWeight: FontWeight.bold)),
          SizedBox(height: 4),
          Row(
            children: [
              Icon(Icons.star, color: Colors.orange, size: 12),
              SizedBox(width: 4),
              Text("4.5", style: TextStyle(fontSize: 12, color: Colors.grey)),
              Spacer(),
              Icon(Icons.shopping_cart_outlined,
                  color: Colors.purple, size: 16),
            ],
          ),
        ],
      ),
    );
  }
}
