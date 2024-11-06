import 'package:flutter_application_copcup/src/common/constants/app_images.dart';

class StockModel {
  final String image;
  final String drills;
  final String price;
  StockModel({
    required this.image,
    required this.drills,
    required this.price,
  });
}

List<StockModel> stockList = [
  StockModel(image: AppImages.burgerImage, drills: 'Drills', price: '25.00'),
  StockModel(image: AppImages.stockTwo, drills: 'Drills', price: '25.00'),
  StockModel(image: AppImages.stockThree, drills: 'Drills', price: '25.00'),
  StockModel(image: AppImages.stockFour, drills: 'Drills', price: '25.00'),
];

class CategoryModel {
  final String image;
  final String name;
  CategoryModel({required this.image, required this.name});
}

List<CategoryModel> categoryList = [
  CategoryModel(image: AppImages.convenienceImage, name: 'Convenience'),
  CategoryModel(image: AppImages.alcoholImage, name: 'Alcohol'),
  CategoryModel(image: AppImages.petSuppliesImage, name: 'Pet Supplies'),
  CategoryModel(image: AppImages.flowerCategory, name: 'Flowers'),
  CategoryModel(image: AppImages.grocery, name: 'Grocery'),
  CategoryModel(image: AppImages.american, name: 'American'),
  CategoryModel(image: AppImages.speciality, name: 'Speciality'),
  CategoryModel(image: AppImages.takeoutFood, name: 'Takeout'),
  CategoryModel(image: AppImages.asianFood, name: 'Asian'),
  CategoryModel(image: AppImages.icecream, name: 'Ice Cream'),
  CategoryModel(image: AppImages.halal, name: 'Halal'),
  CategoryModel(image: AppImages.retails, name: 'Retails'),
  CategoryModel(image: AppImages.carribean, name: 'Carribean'),
  CategoryModel(image: AppImages.indian, name: 'Indian'),
  CategoryModel(image: AppImages.french, name: 'French'),
  CategoryModel(image: AppImages.fast_food, name: 'Fast Foods'),
  CategoryModel(image: AppImages.categoryBurger, name: 'Burger'),
  CategoryModel(image: AppImages.fast_food, name: 'Fast Foods'),
  CategoryModel(image: AppImages.chinese, name: 'Chinese'),
  CategoryModel(image: AppImages.dessert, name: 'Dessert'),
];
