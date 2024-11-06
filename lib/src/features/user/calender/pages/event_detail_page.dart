import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/app_images.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_buton.dart';
import 'package:flutter_svg/flutter_svg.dart';

class EventDetailPage extends StatelessWidget {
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
                    fontSize: 28,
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
                    fontSize: 28,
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
                    fontSize: 28,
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
                    fontSize: 28,
                    fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  FoodItemCard(
                    title: "Cream Chicken",
                    price: 14.99,
                    imageUrl:
                        'https://images.pexels.com/photos/461198/pexels-photo-461198.jpeg',
                  ),
                  FoodItemCard(
                    title: "Fried Fish",
                    price: 18.99,
                    imageUrl:
                        'https://swahilifood.com/wp-content/uploads/2020/06/Swahili-food-27.jpg',
                  ),
                ],
              ),
              SizedBox(
                height: 20,
              ),
              Text(
                "Drinks",
                style: textTheme(context).headlineLarge?.copyWith(
                    color: colorScheme(context).onSurface,
                    fontSize: 28,
                    fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  FoodItemCard(
                    title: "Mint Margarita",
                    price: 14.99,
                    imageUrl:
                        'https://assets.bonappetit.com/photos/5b69f16006027f654a27cd19/1:1/w_2560%2Cc_limit/ba-margarita-1.jpg',
                  ),
                  FoodItemCard(
                    title: "Blue Margarita",
                    price: 18.99,
                    imageUrl:
                        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTfNbSE-gjDAEUDMGcIqshvM7sSQ-osViRnYA&s',
                  ),
                ],
              ),
              SizedBox(
                height: 30,
              ),
              CustomButton(
                iconColor: colorScheme(context).primary,
                arrowCircleColor: colorScheme(context).surface,
                text: 'Go to Cart',
                backgroundColor: colorScheme(context).primary,
                onPressed: () {},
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
