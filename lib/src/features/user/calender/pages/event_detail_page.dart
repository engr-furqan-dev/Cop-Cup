import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/app_images.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_buton.dart';
import 'package:flutter_application_copcup/src/features/user/calender/model/event_detail_model.dart';
import 'package:flutter_application_copcup/src/features/user/calender/widgets/drink_items.dart';
import 'package:flutter_application_copcup/src/features/user/calender/widgets/food_catagory.dart';
import 'package:flutter_application_copcup/src/features/user/calender/widgets/food_item_card.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../routes/go_router.dart';

class EventDetailPage extends StatelessWidget {
  final eventDetails = EventDetails(
    eventName: "Bright light Festival",
    location: "Dubai Concert Hill",
    eventTime: DateTime(2024, 3, 24, 18, 30),
    eventDate: DateTime(2024, 3, 24),
    address: "5/7 Koljwa, 01_Warsaw",
    description:
        "Lorem Ipsum ek placeholder text hai jo printing aur web design mein istemal hota hai...",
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
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      body: Container(
        height: size.height,
        width: size.width,
        padding: EdgeInsets.only(top: 200),
        decoration: BoxDecoration(
          image: DecorationImage(
            image: NetworkImage(
              'https://images.pexels.com/photos/2263436/pexels-photo-2263436.jpeg?cs=srgb&dl=pexels-teddy-2263436.jpg&fm=jpg',
            ),
            fit: BoxFit.cover,
          ),
        ),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(20),
              topRight: Radius.circular(20),
            ),
          ),
          child: SingleChildScrollView(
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
                            color:
                                colorScheme(context).onSurface.withOpacity(0.3),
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
                            color:
                                colorScheme(context).onSurface.withOpacity(0.5),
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
                          color:
                              colorScheme(context).onSurface.withOpacity(0.3),
                          fontWeight: FontWeight.w400,
                        ),
                  ),
                ),
                SizedBox(height: 10),
                Text(
                  "Description",
                  style: textTheme(context).headlineLarge?.copyWith(
                        color: colorScheme(context).onSurface,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                ),
                SizedBox(height: 8),
                Text(
                  eventDetails.description,
                  style: textTheme(context).titleSmall?.copyWith(
                        color: colorScheme(context).onSurface.withOpacity(0.5),
                        fontWeight: FontWeight.w400,
                      ),
                ),
                SizedBox(height: 20),
                Text(
                  "Food List",
                  style: textTheme(context).headlineLarge?.copyWith(
                        color: colorScheme(context).onSurface,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                ),
                SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    FoodCategoryIcon(
                        label: "Convenience",
                        imageurl: AppImages.convenienceImage),
                    FoodCategoryIcon(
                        label: "Alcohol", imageurl: AppImages.alcholImage),
                    FoodCategoryIcon(
                        label: "Pet Supplies",
                        imageurl: AppImages.petSuppliesImage),
                    FoodCategoryIcon(
                        label: "More", imageurl: AppImages.moreImage),
                  ],
                ),
                SizedBox(height: 20),
                Text(
                  "Dishes",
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
                          itemCount: eventDetails.dishesList.length,
                          itemBuilder: (context, index) {
                            return FoodItemCard(
                              title: eventDetails.dishesList[index].title,
                              imageUrl: eventDetails.dishesList[index].imageUrl,
                              duration: eventDetails.dishesList[index].duration,
                              rating: eventDetails.dishesList[index].rating,
                              price: eventDetails.dishesList[index].price,
                            );
                          },
                        ),
                      ),
                    ],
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
                              Animation animation,
                              Animation secondaryAnimation) {
                            return Center(
                              child: Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12),
                                  color: Colors.white,
                                ),
                                width: MediaQuery.of(context).size.width * 0.97,
                                height:
                                    MediaQuery.of(context).size.height * 0.3,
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
                                              color: colorScheme(context)
                                                  .onSurface),
                                        ),
                                        child: Center(
                                          child: Icon(
                                            Icons.close,
                                            color:
                                                colorScheme(context).onSurface,
                                            size: 15,
                                          ),
                                        ),
                                      ),
                                    ),
                                    Center(
                                      child: Text('Age Verification',
                                          style: textTheme(context)
                                              .titleLarge
                                              ?.copyWith(
                                                  color: colorScheme(context)
                                                      .onSurface,
                                                  fontWeight: FontWeight.w600)),
                                    ),
                                    const SizedBox(height: 10),
                                    Center(
                                      child: Text('Please confirm your age',
                                          style: textTheme(context)
                                              .bodySmall
                                              ?.copyWith(
                                                  color: colorScheme(context)
                                                      .onSurface,
                                                  fontWeight: FontWeight.w400)),
                                    ),
                                    const SizedBox(height: 20),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        SizedBox(
                                          width: size.width * 0.42,
                                          height: size.height * 0.08,
                                          child: ElevatedButton(
                                            onPressed: () {
                                              prefs.setBool(
                                                  'ageVerificationShown', true);
                                              Navigator.of(context).pop();
                                            },
                                            style: ElevatedButton.styleFrom(
                                              backgroundColor:
                                                  colorScheme(context).surface,
                                              shape: RoundedRectangleBorder(
                                                side: BorderSide(
                                                    color: colorScheme(context)
                                                        .primary),
                                                borderRadius:
                                                    BorderRadius.circular(30.0),
                                              ),
                                            ),
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Text('I am under 18',
                                                    style: textTheme(context)
                                                        .bodySmall
                                                        ?.copyWith(
                                                            color: colorScheme(
                                                                    context)
                                                                .primary,
                                                            fontWeight:
                                                                FontWeight
                                                                    .w600)),
                                                CircleAvatar(
                                                  radius: 13,
                                                  backgroundColor:
                                                      colorScheme(context)
                                                          .primary,
                                                  child: Icon(
                                                    Icons.arrow_forward,
                                                    color: colorScheme(context)
                                                        .surface,
                                                    size: 15.0,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                        SizedBox(
                                          width: size.width * 0.436,
                                          height: size.height * 0.08,
                                          child: ElevatedButton(
                                            onPressed: () {
                                              context.pushNamed(
                                                  AppRoute.myCartPage);
                                            },
                                            style: ElevatedButton.styleFrom(
                                              backgroundColor:
                                                  colorScheme(context).primary,
                                              shape: RoundedRectangleBorder(
                                                side: BorderSide(
                                                    color: colorScheme(context)
                                                        .primary),
                                                borderRadius:
                                                    BorderRadius.circular(30.0),
                                              ),
                                            ),
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Text('I am 18 or older',
                                                    style: textTheme(context)
                                                        .bodySmall
                                                        ?.copyWith(
                                                            color: colorScheme(
                                                                    context)
                                                                .surface,
                                                            fontWeight:
                                                                FontWeight
                                                                    .w600)),
                                                CircleAvatar(
                                                  radius: 12,
                                                  backgroundColor:
                                                      colorScheme(context)
                                                          .surface,
                                                  child: Icon(
                                                    Icons.arrow_forward,
                                                    color: colorScheme(context)
                                                        .primary,
                                                    size: 13.0,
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
                          });
                    }
                  },
                ),
                SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
