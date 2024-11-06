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

class CustomerModel {
  final String itmes;
  final String quantity;
  final String priceItem;
  final String total;
  CustomerModel(
      {required this.itmes,
      required this.quantity,
      required this.priceItem,
      required this.total});
}

List<CustomerModel> customerFoodList = [
  CustomerModel(
      itmes: 'Burger', quantity: '3', priceItem: '6.00', total: '15.00'),
  CustomerModel(
      itmes: 'Fries', quantity: '4', priceItem: '6.00', total: '6.00'),
];
