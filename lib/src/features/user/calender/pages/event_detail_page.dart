import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/app_images.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_buton.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

import '../../../../routes/go_router.dart';

class EventDetailPage extends StatelessWidget {
  final List<Map<String, dynamic>> drinkItems = [
    {
      'title': 'Mint Margarita',
      'imageUrl':
          'https://assets.bonappetit.com/photos/5b69f16006027f654a27cd19/1:1/w_2560%2Cc_limit/ba-margarita-1.jpg',
      'duration': '24min',
      'rating': 4.8,
      'price': 14.99,
    },
    {
      'title': 'Blue Margarita',
      'imageUrl':
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTfNbSE-gjDAEUDMGcIqshvM7sSQ-osViRnYA&s',
      'duration': '24min',
      'rating': 4.8,
      'price': 18.99,
    },
  ];
  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> foodItems = [
      {
        'title': 'Cream Chicken',
        'imageUrl':
            'https://images.pexels.com/photos/461198/pexels-photo-461198.jpeg',
        'duration': '24min',
        'rating': 4.8,
        'price': 14.99,
      },
      {
        'title': 'Fried Fish',
        'imageUrl':
            'https://swahilifood.com/wp-content/uploads/2020/06/Swahili-food-27.jpg',
        'duration': '24min',
        'rating': 4.8,
        'price': 14.99,
      },
    ];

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
                  topLeft: Radius.circular(20), topRight: Radius.circular(20))),
          child: SingleChildScrollView(
            scrollDirection: Axis.vertical,
            padding: const EdgeInsets.all(16.0),
            child:
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(
                "Bright light Festival",
                style: textTheme(context).headlineLarge?.copyWith(
                    color: colorScheme(context).onSurface,
                    fontSize: 24,
                    fontWeight: FontWeight.bold),
              ),
              SizedBox(
                height: 10,
              ),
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
                    "Friday 24 March, 2024 • 06:30PM to 09:30 PM",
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
                    "Dubai Concert Hill",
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
                    fontSize: 24,
                    fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 8),
              Text(
                "Lorem Ipsum ek placeholder text hai jo printing aur web design mein istemal hota hai. Yeh text Latin se liya gaya hai aur iska asal maksad yeh hai ke design ya layout dikhane ke liye text ki jagah koi bhi meaningful content na ho",
                style: textTheme(context).titleSmall?.copyWith(
                    color: colorScheme(context).onSurface.withOpacity(0.5),
                    fontWeight: FontWeight.w400),
              ),
              SizedBox(height: 20),
              Text(
                "Food List",
                style: textTheme(context).headlineLarge?.copyWith(
                    color: colorScheme(context).onSurface,
                    fontSize: 24,
                    fontWeight: FontWeight.bold),
              ),
              SizedBox(
                height: 20,
              ),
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
                      label: "More", imageurl: AppImages.convenienceImage),
                ],
              ),
              SizedBox(
                height: 20,
              ),
              Text(
                "Dishes",
                style: textTheme(context).headlineLarge?.copyWith(
                    color: colorScheme(context).onSurface,
                    fontSize: 24,
                    fontWeight: FontWeight.bold),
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
                        itemCount: foodItems.length,
                        itemBuilder: (context, index) {
                          return FoodItemCard(
                            title: foodItems[index]['title'],
                            imageUrl: foodItems[index]['imageUrl'],
                            duration: foodItems[index]['duration'],
                            rating: foodItems[index]['rating'],
                            price: foodItems[index]['price'],
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: 20,
              ),
              Text(
                "Drinks",
                style: textTheme(context).headlineLarge?.copyWith(
                    color: colorScheme(context).onSurface,
                    fontSize: 24,
                    fontWeight: FontWeight.bold),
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
                        itemCount: drinkItems.length,
                        itemBuilder: (context, index) {
                          return DrinkItems(
                            title: drinkItems[index]['title'],
                            imageUrl: drinkItems[index]['imageUrl'],
                            duration: drinkItems[index]['duration'],
                            rating: drinkItems[index]['rating'],
                            price: drinkItems[index]['price'],
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: 30,
              ),
              CustomButton(
                iconColor: colorScheme(context).primary,
                arrowCircleColor: colorScheme(context).surface,
                text: 'Go to Cart',
                backgroundColor: colorScheme(context).primary,
                onPressed: () {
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
                            width: MediaQuery.of(context).size.width * 0.95,
                            height: MediaQuery.of(context).size.height * 0.3,
                            padding: EdgeInsets.all(20),
                            child: Column(children: [
                              Align(
                                alignment: Alignment.topRight,
                                child: Container(
                                  height: 20,
                                  width: 20,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                        color: colorScheme(context).onSurface),
                                  ),
                                  child: Center(
                                      child: Icon(
                                    Icons.close,
                                    color: colorScheme(context).onSurface,
                                    size: 15,
                                  )),
                                ),
                              ),
                              Center(
                                child: Text('Age Verification',
                                    style: textTheme(context)
                                        .titleLarge
                                        ?.copyWith(
                                            color:
                                                colorScheme(context).onSurface,
                                            fontWeight: FontWeight.w600)),
                              ),
                              Center(
                                child: Text('Please confirm your age',
                                    style: textTheme(context)
                                        .bodySmall
                                        ?.copyWith(
                                            color:
                                                colorScheme(context).onSurface,
                                            fontWeight: FontWeight.w400)),
                              ),
                              const SizedBox(height: 20),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  SizedBox(
                                    width: size.width * 0.43,
                                    height: size.height * 0.08,
                                    child: ElevatedButton(
                                      onPressed: () {
                                        context.pop();
                                      },
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor:
                                            colorScheme(context).surface,
                                        shape: RoundedRectangleBorder(
                                          side: BorderSide(
                                              color:
                                                  colorScheme(context).primary),
                                          borderRadius:
                                              BorderRadius.circular(30.0),
                                        ),
                                      ),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text('I am under 18',
                                              style: textTheme(context)
                                                  .bodySmall
                                                  ?.copyWith(
                                                      color:
                                                          colorScheme(context)
                                                              .primary,
                                                      fontWeight:
                                                          FontWeight.w600)),
                                          CircleAvatar(
                                            radius: 15,
                                            backgroundColor:
                                                colorScheme(context).primary,
                                            child: Icon(
                                              Icons.arrow_forward,
                                              color:
                                                  colorScheme(context).surface,
                                              size: 15.0,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    width: size.width * 0.4,
                                    height: size.height * 0.08,
                                    child: ElevatedButton(
                                      onPressed: () {
                                        context.pushNamed(AppRoute.myCartPage);
                                      },
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor:
                                            colorScheme(context).primary,
                                        shape: RoundedRectangleBorder(
                                          side: BorderSide(
                                              color:
                                                  colorScheme(context).primary),
                                          borderRadius:
                                              BorderRadius.circular(30.0),
                                        ),
                                      ),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text('I am 18 old',
                                              style: textTheme(context)
                                                  .bodySmall
                                                  ?.copyWith(
                                                      color:
                                                          colorScheme(context)
                                                              .surface,
                                                      fontWeight:
                                                          FontWeight.w600)),
                                          CircleAvatar(
                                            radius: 15,
                                            backgroundColor:
                                                colorScheme(context).surface,
                                            child: Icon(
                                              Icons.arrow_forward,
                                              color:
                                                  colorScheme(context).primary,
                                              size: 15.0,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ]),
                          ),
                        );
                      });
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
  final String imageUrl;
  final String duration;
  final double rating;
  final double price;

  const FoodItemCard({
    required this.title,
    required this.imageUrl,
    required this.duration,
    required this.rating,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        Padding(
          padding: const EdgeInsets.all(5.0),
          child: Container(
            margin: EdgeInsets.only(top: 50),
            padding: EdgeInsets.symmetric(horizontal: 28, vertical: 20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.2),
                  spreadRadius: 2,
                  blurRadius: 5,
                ),
              ],
            ),
            child: Column(
              children: [
                SizedBox(height: 40),
                Text(
                  title,
                  style: textTheme(context).bodyLarge?.copyWith(
                      color: colorScheme(context).onSurface,
                      fontWeight: FontWeight.w700),
                ),
                SizedBox(height: 4),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(duration,
                        style: TextStyle(fontSize: 14, color: Colors.grey)),
                    SizedBox(width: 4),
                    Icon(Icons.star, color: Colors.amber, size: 16),
                    Text(
                      rating.toString(),
                      style: textTheme(context).labelMedium?.copyWith(
                          color:
                              colorScheme(context).onSurface.withOpacity(0.3),
                          fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
                SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    RichText(
                      text: TextSpan(
                        text: '\$14'.split(" ").isNotEmpty
                            ? '\$14'.split(" ")[0] + " "
                            : "\$14",
                        style: textTheme(context).titleSmall!.copyWith(
                              color: colorScheme(context).primary,
                              fontWeight: FontWeight.w700,
                            ),
                        children: <TextSpan>[
                          TextSpan(
                            text: '.99',
                            style: textTheme(context).labelMedium!.copyWith(
                                  color: colorScheme(context)
                                      .onSurface
                                      .withOpacity(0.3),
                                  fontWeight: FontWeight.w700,
                                ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 5),
                    Container(
                      height: 26,
                      width: 28,
                      decoration: BoxDecoration(
                        color: colorScheme(context).onSurface.withOpacity(0.3),
                        borderRadius: BorderRadius.circular(9),
                      ),
                      child: Center(
                        child: Icon(
                          Icons.remove,
                          color: colorScheme(context).primary,
                          size: 15,
                        ),
                      ),
                    ),
                    SizedBox(width: 5),
                    Text(
                      '03',
                      style: textTheme(context).bodyLarge?.copyWith(
                          color: colorScheme(context).onSurface,
                          fontWeight: FontWeight.w600),
                    ),
                    SizedBox(width: 5),
                    Container(
                      height: 26,
                      width: 28,
                      decoration: BoxDecoration(
                        color: colorScheme(context).primary,
                        borderRadius: BorderRadius.circular(9),
                      ),
                      child: Center(
                        child: Icon(
                          Icons.add,
                          color: colorScheme(context).surface,
                          size: 15,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        Positioned(
          top: 0,
          child: CircleAvatar(
            radius: 50,
            backgroundImage: NetworkImage(imageUrl),
          ),
        ),
      ],
    );
  }
}

class DrinkItems extends StatelessWidget {
  final String title;
  final String imageUrl;
  final String duration;
  final double rating;
  final double price;

  const DrinkItems({
    required this.title,
    required this.imageUrl,
    required this.duration,
    required this.rating,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        Padding(
          padding: const EdgeInsets.all(5.0),
          child: Container(
            margin: EdgeInsets.only(top: 50),
            padding: EdgeInsets.symmetric(horizontal: 28, vertical: 20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.2),
                  spreadRadius: 2,
                  blurRadius: 5,
                ),
              ],
            ),
            child: Column(
              children: [
                SizedBox(height: 40),
                Text(
                  title,
                  style: textTheme(context).bodyLarge?.copyWith(
                      color: colorScheme(context).onSurface,
                      fontWeight: FontWeight.w700),
                ),
                SizedBox(height: 4),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(duration,
                        style: TextStyle(fontSize: 14, color: Colors.grey)),
                    SizedBox(width: 4),
                    Icon(Icons.star, color: Colors.amber, size: 16),
                    Text(
                      rating.toString(),
                      style: textTheme(context).labelMedium?.copyWith(
                          color:
                              colorScheme(context).onSurface.withOpacity(0.3),
                          fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
                SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    RichText(
                      text: TextSpan(
                        text: '\$14'.split(" ").isNotEmpty
                            ? '\$14'.split(" ")[0] + " "
                            : "\$14",
                        style: textTheme(context).titleSmall!.copyWith(
                              color: colorScheme(context).primary,
                              fontWeight: FontWeight.w700,
                            ),
                        children: <TextSpan>[
                          TextSpan(
                            text: '.99',
                            style: textTheme(context).labelMedium!.copyWith(
                                  color: colorScheme(context)
                                      .onSurface
                                      .withOpacity(0.3),
                                  fontWeight: FontWeight.w700,
                                ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 5),
                    Container(
                      height: 26,
                      width: 28,
                      decoration: BoxDecoration(
                        color: colorScheme(context).onSurface.withOpacity(0.3),
                        borderRadius: BorderRadius.circular(9),
                      ),
                      child: Center(
                        child: Icon(
                          Icons.remove,
                          color: colorScheme(context).primary,
                          size: 15,
                        ),
                      ),
                    ),
                    SizedBox(width: 5),
                    Text(
                      '03',
                      style: textTheme(context).bodyLarge?.copyWith(
                          color: colorScheme(context).onSurface,
                          fontWeight: FontWeight.w600),
                    ),
                    SizedBox(width: 5),
                    Container(
                      height: 26,
                      width: 28,
                      decoration: BoxDecoration(
                        color: colorScheme(context).primary,
                        borderRadius: BorderRadius.circular(9),
                      ),
                      child: Center(
                        child: Icon(
                          Icons.add,
                          color: colorScheme(context).surface,
                          size: 15,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        Positioned(
          top: 0,
          child: CircleAvatar(
            radius: 50,
            backgroundImage: NetworkImage(imageUrl),
          ),
        ),
      ],
    );
  }
}
