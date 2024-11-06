import 'package:flutter_application_copcup/src/common/constants/app_images.dart';

class FoodModel {
  final String foodImage;
  final String foodName;
  final String foodDesc;
  FoodModel({
    required this.foodImage,
    required this.foodName,
    required this.foodDesc,
  });
}

List<FoodModel> foodList = [
  FoodModel(
      foodImage: AppImages.burgerImage,
      foodName: 'Zinger Burger',
      foodDesc: '123 Club street,Downtown'),
  FoodModel(
      foodImage: AppImages.burgerImage,
      foodName: 'Zinger Burger',
      foodDesc: '123 Club street,Downtown'),
];
