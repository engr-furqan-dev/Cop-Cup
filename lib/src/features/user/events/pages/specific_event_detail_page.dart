// ignore_for_file: deprecated_member_use

import 'dart:developer';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_shimer.dart';
import 'package:flutter_application_copcup/src/features/responsible/add_event/controller/event_controller.dart';
import 'package:flutter_application_copcup/src/features/responsible/add_food_catagory/provider/food_catagory_provider.dart';
import 'package:flutter_application_copcup/src/routes/go_router.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class SpecificEventDetailPage extends StatefulWidget {
  final int id;
  const SpecificEventDetailPage({super.key, required this.id});

  @override
  State<SpecificEventDetailPage> createState() =>
      _SpecificEventDetailPageState();
}

class _SpecificEventDetailPageState extends State<SpecificEventDetailPage> {
  bool isAddressExpanded = false;
  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      getSpecifcEventFoodCatagory();
    });
    super.initState();
  }

  getSpecifcEventFoodCatagory() async {
    final provider = Provider.of<EventController>(context, listen: false);

    await provider.getEventAndFoodCategories(widget.id);

    log('Length ------------${provider.eventDetails}');
  }

  final FoodCategoryProvider foodCategoryProvider = FoodCategoryProvider();
  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<EventController>(context, listen: false);
    log('Length ------------${provider.eventDetails}');
    final size = MediaQuery.of(context).size;

    return Scaffold(
      body: Consumer<EventController>(builder: (context, provider, child) {
        if (provider.isEventLoadings) {
          return Center(
            child: CustomShimmer(height: size.height),
          );
        }
        if (provider.eventDetails == null) {
          return Center(
            child: CustomShimmer(height: size.height,),
          );
        }
        final event = provider.eventDetails!.event;

        final foodList = provider.eventDetails!.foodCategories;

        return Container(
          height: size.height,
          width: size.width,
          padding: EdgeInsets.only(top: 200),
          decoration: BoxDecoration(
            image: DecorationImage(
              image: NetworkImage(event.image),
              fit: BoxFit.fill,
            ),
          ),
          child: Container(
            decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(20),
                    topRight: Radius.circular(20))),
            child: SingleChildScrollView(
              scrollDirection: Axis.vertical,
              padding: const EdgeInsets.all(16.0),
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      event.eventName,
                      style: textTheme(context).headlineLarge?.copyWith(
                          color: colorScheme(context).onSurface,
                          fontSize: 28,
                          fontWeight: FontWeight.bold),
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    // Row(
                    //   children: [
                    //     SvgPicture.asset(
                    //       AppIcons.calenderActiveIcon,
                    //       height: 15,
                    //       width: 15,
                    //       color: colorScheme(context).onSurface,
                    //     ),
                    //     SizedBox(width: 5),
                    //     Text(
                    //     provider.eventDetails!.days.toString(),
                    //       style: textTheme(context).titleSmall?.copyWith(
                    //           fontSize: 14,
                    //           color: colorScheme(context)
                    //               .onSurface
                    //               .withOpacity(0.3),
                    //           fontWeight: FontWeight.w400),
                    //     ),
                    //   ],
                    // ),
                    Row(
                      children: [
                        Icon(Icons.location_on, size: 16),
                        SizedBox(width: 5),
                        Expanded(
                          child: Text(
                            event.address,
                            overflow: TextOverflow.ellipsis,
                            softWrap: true,
                            maxLines: isAddressExpanded ? null : 2,
                            style: textTheme(context).titleMedium?.copyWith(
                                  color: colorScheme(context)
                                      .onSurface
                                      .withOpacity(0.5),
                                  fontWeight: FontWeight.w600,
                                ),
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            setState(() {
                              isAddressExpanded = !isAddressExpanded;
                            });
                          },
                          child: Text(
                            isAddressExpanded ? 'See Less' : 'See More',
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 5),
                    // Padding(
                    //   padding: const EdgeInsets.only(left: 20),
                    //   child: Text(
                    //     "5/7 Koljwa,01_Warsaw",
                    //     style: textTheme(context).titleSmall?.copyWith(
                    //         fontSize: 14,
                    //         color:
                    //             colorScheme(context).onSurface.withOpacity(0.3),
                    //         fontWeight: FontWeight.w400),
                    //   ),
                    // ),
                    Text(
                      AppLocalizations.of(context)!.na_eventDescription,
                      style: textTheme(context).headlineLarge?.copyWith(
                          color: colorScheme(context).onSurface,
                          fontSize: 28,
                          fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 8),
                    Text(
                      event.description,
                      style: textTheme(context).titleSmall?.copyWith(
                          color:
                              colorScheme(context).onSurface.withOpacity(0.5),
                          fontWeight: FontWeight.w400),
                    ),
                    SizedBox(height: 20),
                    Text(
                      AppLocalizations.of(context)!.foodLists,
                      style: textTheme(context).headlineLarge?.copyWith(
                          color: colorScheme(context).onSurface,
                          fontSize: 28,
                          fontWeight: FontWeight.bold),
                    ),
                    SizedBox(
                      height: 20,
                    ),
                    Container(
                      height: 110,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        itemCount: foodList.length,
                        itemBuilder: (context, index) {
                          print(foodList);

                          final foodcategory = foodList[index];
                          // final foodCatagories =
                          //     foodcategory.foodCategories[index];
                          // final isSelected =
                          //     // foodCategoryProvider.selectedCategory ==
                          //     //     foodcategory.name;

                          return GestureDetector(
                            onTap: () async {
                              final result = await context.pushNamed(
                                AppRoute.specificFoodCatagoryFoodItems,
                                extra: foodcategory.id,
                              );
                            },
                            child: Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 2),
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
                                        color:
                                            // isSelected
                                            //     ? Colors.purple
                                            //     :
                                            Colors.grey,
                                        width: 2,
                                      ),
                                    ),
                                    child: ClipOval(
                                      child: CachedNetworkImage(
                                        imageUrl: "${foodcategory.image}",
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
                                    foodcategory.name,
                                    style: TextStyle(
                                      fontSize: 10,
                                      fontWeight:
                                          // isSelected
                                          //     ? FontWeight.bold
                                          //     :
                                          FontWeight.normal,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    //   },
                    // ),
                    SizedBox(
                      height: 20,
                    ),
                  ]),
            ),
          ),
        );
      }),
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
