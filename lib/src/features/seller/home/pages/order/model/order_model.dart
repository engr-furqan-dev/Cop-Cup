import 'package:flutter_application_copcup/src/common/constants/app_images.dart';

class OrderCompleteModel {
  final String image;
  final String name;
  final String orderId;
  final String dayAndTime;
  final String itemCount;
  final String price;
  OrderCompleteModel({
    required this.image,
    required this.name,
    required this.orderId,
    required this.dayAndTime,
    required this.itemCount,
    required this.price,
  });
}

List<OrderCompleteModel> orderCompleteList = [
  OrderCompleteModel(
      image: AppImages.kfcBroast,
      name: 'Nike Sneakers',
      orderId: '3132436',
      dayAndTime: '29 Nov, 01:20 pm ',
      itemCount: '2 items',
      price: '50.00'),
  OrderCompleteModel(
      image: AppImages.chickenCurry,
      name: 'Chicken Curry',
      orderId: '3132436',
      dayAndTime: '29 Nov, 01:20 pm ',
      itemCount: '2 items',
      price: '50.00'),
  OrderCompleteModel(
      image: AppImages.desiBariyani,
      name: 'Chicken Curry',
      orderId: '3132436',
      dayAndTime: '29 Nov, 01:20 pm ',
      itemCount: '2 items',
      price: '50.00'),
];
