import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/app_images.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_app_bar.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_buton.dart';
import 'package:flutter_application_copcup/src/features/responsible/add_food_catagory/controller/add_food_catagory_controller.dart';
import 'package:flutter_application_copcup/src/features/responsible/add_food_item/controller/food_item_controller.dart';
import 'package:flutter_application_copcup/src/features/user/calender/model/event_detail_model.dart';
import 'package:flutter_application_copcup/src/features/user/calender/widgets/drink_items.dart';
import 'package:flutter_application_copcup/src/features/user/calender/widgets/food_catagory.dart';
import 'package:flutter_application_copcup/src/features/user/calender/widgets/food_item_card.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../routes/go_router.dart';

class EventDetailPage extends StatefulWidget {
  @override
  State<EventDetailPage> createState() => _EventDetailPageState();
}

class _EventDetailPageState extends State<EventDetailPage> {
  Future<bool> checkAgeVerificationStatus() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getBool('ageVerificationShown') ?? false;
  }

  final eventDetails = EventDetails(
    eventName: "Bright light Festival",
    location: "Dubai Concert Hill",
    eventTime: DateTime(2024, 3, 24, 18, 30),
    eventDate: DateTime(2024, 3, 24),
    address: "5/7 Koljwa, 01_Warsaw",
    description:
        "Lorem Ipsum ek placeholder text hai jo printing aur web design mein istemal hota hai. Yeh text Latin se liya gaya hai aur iska asal maksad yeh hai ke design ya layout dikhane ke liye text ki jagah koi bhi meaningful content na ho",
    foodList: [
      FoodItem(
        title: 'Cream Chicken',
        imageUrl:
            'https://images.pexels.com/photos/461198/pexels-photo-461198.jpeg',
        duration: '24min',
        rating: 4.8,
        price: 14.99,
      ),
      FoodItem(
        title: 'Fried Fish',
        imageUrl:
            'https://swahilifood.com/wp-content/uploads/2020/06/Swahili-food-27.jpg',
        duration: '24min',
        rating: 4.8,
        price: 14.99,
      ),
    ],
    dishesList: [
      FoodItem(
        title: 'Cream Chicken',
        imageUrl:
            'https://images.pexels.com/photos/461198/pexels-photo-461198.jpeg',
        duration: '24min',
        rating: 4.8,
        price: 14.99,
      ),
      FoodItem(
        title: 'Fried Fish',
        imageUrl:
            'https://swahilifood.com/wp-content/uploads/2020/06/Swahili-food-27.jpg',
        duration: '24min',
        rating: 4.8,
        price: 14.99,
      ),
    ],
    drinkList: [
      DrinkItem(
        title: 'Mint Margarita',
        imageUrl:
            'https://assets.bonappetit.com/photos/5b69f16006027f654a27cd19/1:1/w_2560%2Cc_limit/ba-margarita-1.jpg',
        duration: '24min',
        rating: 4.8,
        price: 14.99,
      ),
      DrinkItem(
        title: 'Blue Margarita',
        imageUrl:
            'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTfNbSE-gjDAEUDMGcIqshvM7sSQ-osViRnYA&s',
        duration: '24min',
        rating: 4.8,
        price: 18.99,
      ),
    ],
  );

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      getFoodCategory();
    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      getFoodCategory();
      getFoodItems();
    });
    super.initState();
  }

  getFoodCategory() async {
    final provider =
        Provider.of<FoodCatagoryController>(context, listen: false);
    await provider.getFoodCategoryList();
    print(provider.foodCategoryList);
  }

  //! Food Items
  getFoodItems() async {
    final provider = Provider.of<FoodItemController>(context, listen: false);
    await provider.getFoodItemList();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    void navigateBasedOnAgeVerification() async {
      bool isAgeVerified = await checkAgeVerificationStatus();
      Future.delayed(
        const Duration(seconds: 4),
        () {
          if (isAgeVerified) {
            context.pushNamed(AppRoute.myCartPage);
          } else {
            context.pushNamed(AppRoute.myCartPage);
          }
        },
      );
    }

    return Scaffold(
      appBar: CustomAppBar(
        title: 'Event Details',
      ),
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              eventDetails.eventName,
              style: textTheme(context).headlineLarge?.copyWith(
                    color: colorScheme(context).onSurface,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
            ),
            SizedBox(height: 10),
            Row(
              children: [
                SvgPicture.asset(
                  AppIcons.calenderIcon,
                  height: 15,
                  width: 15,
                  color: colorScheme(context).onSurface,
                ),
                SizedBox(width: 5),
                Text(
                  "${eventDetails.eventDate.toLocal().toString().split(' ')[0]} • ${eventDetails.eventTime.hour}:${eventDetails.eventTime.minute} PM",
                  style: textTheme(context).titleSmall?.copyWith(
                        fontSize: 14,
                        color: colorScheme(context).onSurface.withOpacity(0.3),
                        fontWeight: FontWeight.w400,
                      ),
                ),
              ],
            ),
            Row(
              children: [
                Icon(Icons.location_on, size: 16),
                SizedBox(width: 5),
                Text(
                  eventDetails.location,
                  style: textTheme(context).titleMedium?.copyWith(
                        color: colorScheme(context).onSurface.withOpacity(0.5),
                        fontWeight: FontWeight.w600,
                      ),
                ),
              ],
            ),
            SizedBox(height: 5),
            Padding(
              padding: const EdgeInsets.only(left: 20),
              child: Text(
                eventDetails.address,
                style: textTheme(context).titleSmall?.copyWith(
                      fontSize: 14,
                      color: colorScheme(context).onSurface.withOpacity(0.3),
                      fontWeight: FontWeight.w400,
                    ),
              ),
            ),
            SizedBox(height: 5),
            Text(
              "Description",
              style: textTheme(context).headlineLarge?.copyWith(
                    color: colorScheme(context).onSurface,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
            ),
            SizedBox(height: 3),
            Text(
              eventDetails.description,
              style: textTheme(context).titleSmall?.copyWith(
                    color: colorScheme(context).onSurface.withOpacity(0.5),
                    fontWeight: FontWeight.w400,
                  ),
            ),
            SizedBox(height: 10),
            Text(
              "Food List",
              style: textTheme(context).headlineLarge?.copyWith(
                    color: colorScheme(context).onSurface,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
            ),
            SizedBox(height: 10),
            Consumer<FoodCatagoryController>(
              builder: (context, provider, child) {
                return LayoutBuilder(
                  builder: (context, constraints) {
                    // Determine the maximum number of items that can fit in a row
                    double availableWidth = constraints.maxWidth;
                    double itemWidth =
                        90; // Approximate width of each category item
                    int itemsThatFit = (availableWidth / itemWidth).floor();

                    // Add a "More" item if the list overflows
                    bool showMore =
                        provider.foodCategoryList.length > itemsThatFit;
                    int visibleItems =
                        showMore ? itemsThatFit - 1 : itemsThatFit;

                    return Wrap(
                      spacing: 8.0, // Spacing between items
                      children: [
                        ...List.generate(
                          visibleItems.clamp(
                              0, provider.foodCategoryList.length),
                          (index) {
                            final category = provider.foodCategoryList[index];
                            return FoodCategoryIcon(
                              label: category.categoryName!,
                              imageurl: category.image!,
                            );
                          },
                        ),
                        if (showMore)
                          GestureDetector(
                            onTap: () {
                              // Handle "More" action (e.g., navigate to a full list)
                            },
                            child: Container(
                              height: 75,
                              width: 75,
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: colorScheme(context)
                                      .onSurface
                                      .withOpacity(0.3),
                                ),
                                shape: BoxShape.circle,
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(100),
                                child: Image.asset(
                                  AppImages.moreImage,
                                ),
                              ),
                            ),
                          ),
                      ],
                    );
                  },
                );
              },
            ),

            // Consumer<FoodCatagoryController>(
            //   builder: (context, provider, child) => Row(
            //     children: [
            //       Row(
            //         mainAxisAlignment: MainAxisAlignment.spaceAround,
            //         children: List.generate(
            //           provider.foodCategoryList.length > 3
            //               ? 4
            //               : provider.foodCategoryList.length,
            //           (index) {
            //             final category = provider.foodCategoryList[index];
            //             return index < 3
            //                 ? Padding(
            //                     padding: const EdgeInsets.only(right: 8.0),
            //                     child: FoodCategoryIcon(
            //                       label: category.categoryName!,
            //                       imageurl: category.image!,
            //                     ),
            //                   )
            //                 : Container(
            //                     height: 75,
            //                     // width: 75,
            //                     decoration: BoxDecoration(
            //                       border: Border.all(
            //                         color: colorScheme(context)
            //                             .onSurface
            //                             .withOpacity(0.3),
            //                       ),
            //                       shape: BoxShape.circle,
            //                     ),
            //                     child: ClipRRect(
            //                       borderRadius:
            //                           BorderRadius.all(Radius.circular(100)),
            //                       child: Image.asset(
            //                         AppImages.moreImage,
            //                       ),
            //                     ),
            //                   );
            //           },
            //         ),
            //       ),
            //       // SizedBox(width: 8),
            //       // Expanded(
            //       //   child: Column(
            //       //     children: [
            //       //       Container(
            //       //         height: 75,
            //       //         // width: 75,
            //       //         decoration: BoxDecoration(
            //       //           border: Border.all(
            //       //             color: colorScheme(context)
            //       //                 .onSurface
            //       //                 .withOpacity(0.3),
            //       //           ),
            //       //           shape: BoxShape.circle,
            //       //         ),
            //       //         child: ClipRRect(
            //       //           borderRadius:
            //       //               BorderRadius.all(Radius.circular(100)),
            //       //           child: Image.asset(
            //       //             AppImages.moreImage,
            //       //           ),
            //       //         ),
            //       //       ),
            //       //       SizedBox(height: 5),
            //       //       Text("More", style: TextStyle(fontSize: 12)),
            //       //     ],
            //       //   ),
            //       // ),
            //     ],
            //   ),
            // ),
            SizedBox(height: 10),
            Text(
              "Dishes",
              style: textTheme(context).headlineLarge?.copyWith(
                    color: colorScheme(context).onSurface,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
            ),
            Consumer<FoodItemController>(
              builder: (context, provider, child) => Container(
                height: 230,
                width: double.infinity,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Expanded(
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: provider.foodItemList.length,
                        itemBuilder: (context, index) {
                          final food = provider.foodItemList[index];
                          Duration difference =
                              food.endTime!.difference(food.startTime!);

                          int hours = difference.inHours;
                          int minutes = difference.inMinutes % 60;

                          String formattedDifference =
                              "$hours hour${hours != 1 ? 's' : ''} $minutes minute${minutes != 1 ? 's' : ''}";

                          return FoodItemCard(
                            ontap: () {
                              context.pushNamed(
                                AppRoute.productDetailPage,
                                extra: {
                                  'id': food.id,
                                  'title': food.name,
                                  'imageUrl': food.image!,
                                  'duration': formattedDifference,
                                  'rating': 0.0,
                                  'price': food.price,
                                },
                              );
                            },
                            title: food.name!,
                            imageUrl: food.image!,
                            duration: formattedDifference,
                            rating: 0,
                            price: food.price!,
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 20),
            Text(
              "Drinks",
              style: textTheme(context).headlineLarge?.copyWith(
                    color: colorScheme(context).onSurface,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
            ),
            SizedBox(height: 10),
            Container(
              height: 230,
              width: double.infinity,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Expanded(
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: eventDetails.drinkList.length,
                      itemBuilder: (context, index) {
                        return DrinkItems(
                          ontap: () {
                            context.pushNamed(
                              AppRoute.productDetailPage,
                              extra: {
                                'title': eventDetails.drinkList[index].title,
                                'imageUrl':
                                    eventDetails.drinkList[index].imageUrl,
                                'duration':
                                    eventDetails.drinkList[index].duration,
                                'rating': eventDetails.drinkList[index].rating,
                                'price': eventDetails.drinkList[index].price,
                              },
                            );
                          },
                          title: eventDetails.drinkList[index].title,
                          imageUrl: eventDetails.drinkList[index].imageUrl,
                          duration: eventDetails.drinkList[index].duration,
                          rating: eventDetails.drinkList[index].rating,
                          price: eventDetails.drinkList[index].price,
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 10),
            Center(
              child: Text(
                'You must have to be older than 18yo and abusing alcohol is dangerous for the health',
                style: textTheme(context).labelSmall?.copyWith(
                      fontSize: 7,
                      color: colorScheme(context).error,
                      fontWeight: FontWeight.w700,
                    ),
              ),
            ),
            SizedBox(height: 30),
            CustomButton(
                iconColor: colorScheme(context).primary,
                arrowCircleColor: colorScheme(context).surface,
                text: 'Go to Cart',
                backgroundColor: colorScheme(context).primary,
                onPressed: () async {
                  SharedPreferences prefs =
                      await SharedPreferences.getInstance();
                  bool? isDialogShown = prefs.getBool('ageVerificationShown');

                  if (isDialogShown == null || !isDialogShown) {
                    showGeneralDialog(
                      context: context,
                      barrierDismissible: true,
                      barrierLabel: MaterialLocalizations.of(context)
                          .modalBarrierDismissLabel,
                      barrierColor: Colors.black45,
                      transitionDuration: const Duration(milliseconds: 200),
                      pageBuilder: (BuildContext buildContext,
                          Animation animation, Animation secondaryAnimation) {
                        return Center(
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              color: Colors.white,
                            ),
                            width: MediaQuery.of(context).size.width * 0.86,
                            height: MediaQuery.of(context).size.height * 0.3,
                            padding: EdgeInsets.all(20),
                            child: Column(
                              children: [
                                Align(
                                  alignment: Alignment.topRight,
                                  child: Container(
                                    height: 20,
                                    width: 20,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      border: Border.all(
                                        color: Theme.of(context)
                                            .colorScheme
                                            .onSurface,
                                      ),
                                    ),
                                    child: Center(
                                      child: GestureDetector(
                                        onTap: () {
                                          Navigator.pop(context);
                                        },
                                        child: Icon(
                                          Icons.close,
                                          color: Theme.of(context)
                                              .colorScheme
                                              .onSurface,
                                          size: 15,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                Center(
                                  child: Text(
                                    'Age Verification',
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleLarge
                                        ?.copyWith(
                                          color: Theme.of(context)
                                              .colorScheme
                                              .onSurface,
                                          fontWeight: FontWeight.w600,
                                        ),
                                  ),
                                ),
                                const SizedBox(height: 10),
                                Center(
                                  child: Text(
                                    'Please confirm your age',
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodySmall
                                        ?.copyWith(
                                          color: Theme.of(context)
                                              .colorScheme
                                              .onSurface,
                                          fontWeight: FontWeight.w400,
                                        ),
                                  ),
                                ),
                                const SizedBox(height: 20),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    ElevatedButton(
                                      onPressed: () {
                                        prefs.setBool(
                                            'ageVerificationShown', true);
                                        Navigator.of(context).pop();
                                      },
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: Theme.of(context)
                                            .colorScheme
                                            .surface,
                                        shape: RoundedRectangleBorder(
                                          side: BorderSide(
                                              color: Theme.of(context)
                                                  .colorScheme
                                                  .primary),
                                          borderRadius:
                                              BorderRadius.circular(30.0),
                                        ),
                                      ),
                                      child: Text(
                                        'I am under 18',
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodySmall
                                            ?.copyWith(
                                              color: Theme.of(context)
                                                  .colorScheme
                                                  .primary,
                                              fontWeight: FontWeight.w600,
                                            ),
                                      ),
                                    ),
                                    ElevatedButton(
                                      onPressed: () {
                                        prefs.setBool(
                                            'ageVerificationShown', true);
                                        Navigator.of(context)
                                            .pop(); // Close dialog
                                        context.pushNamed(AppRoute.myCartPage);
                                      },
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: Theme.of(context)
                                            .colorScheme
                                            .primary,
                                        shape: RoundedRectangleBorder(
                                          side: BorderSide(
                                              color: Theme.of(context)
                                                  .colorScheme
                                                  .primary),
                                          borderRadius:
                                              BorderRadius.circular(30.0),
                                        ),
                                      ),
                                      child: Text(
                                        'I am 18 or older',
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodySmall
                                            ?.copyWith(
                                              color: Theme.of(context)
                                                  .colorScheme
                                                  .surface,
                                              fontWeight: FontWeight.w600,
                                            ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    );
                  } else {
                    context.pushNamed(AppRoute.myCartPage);
                  }
                }),
            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
