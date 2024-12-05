// class OrderModel {
//   final int id;
//   final int userId;
//   final String amount;
//   final String status;
//   final String stripeSessionId;
//   final int sellerId;
//   final String qrCodePath;
//   final DateTime createdAt;
//   final DateTime updatedAt;
//   final String confirmationToken;
//   final List<dynamic> orderItems;

//   OrderModel({
//     required this.id,
//     required this.userId,
//     required this.amount,
//     required this.status,
//     required this.stripeSessionId,
//     required this.sellerId,
//     required this.qrCodePath,
//     required this.createdAt,
//     required this.updatedAt,
//     required this.confirmationToken,
//     required this.orderItems,
//   });

//   factory OrderModel.fromJson(Map<String, dynamic> json) {
//     return OrderModel(
//       id: json['id'],
//       userId: json['user_id'],
//       amount: json['amount'],
//       status: json['status'],
//       stripeSessionId: json['stripe_session_id'],
//       sellerId: json['seller_id'],
//       qrCodePath: json['qr_code_path'],
//       createdAt: DateTime.parse(json['created_at']),
//       updatedAt: DateTime.parse(json['updated_at']),
//       confirmationToken: json['confirmation_token'],
//       orderItems: json['order_items'] ?? [],
//     );
//   }

//   Map<String, dynamic> toJson() {
//     return {
//       'id': id,
//       'user_id': userId,
//       'amount': amount,
//       'status': status,
//       'stripe_session_id': stripeSessionId,
//       'seller_id': sellerId,
//       'qr_code_path': qrCodePath,
//       'created_at': createdAt.toIso8601String(),
//       'updated_at': updatedAt.toIso8601String(),
//       'confirmation_token': confirmationToken,
//       'order_items': orderItems,
//     };
//   }
// }

import 'dart:developer';

import 'package:flutter_application_copcup/src/models/food_item_model.dart';

class OrderModel {
  final int id;
  final int userId;
  final String amount;
  final String status;
  final String stripeSessionId;
  final int sellerId;
  final String qrCodePath;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String confirmationToken;
  final List<OrderItemModel> orderItems;

  OrderModel({
    required this.id,
    required this.userId,
    required this.amount,
    required this.status,
    required this.stripeSessionId,
    required this.sellerId,
    required this.qrCodePath,
    required this.createdAt,
    required this.updatedAt,
    required this.confirmationToken,
    required this.orderItems,
  });

  factory OrderModel.fromJson(Map<String, dynamic> json) {
    var orderItemsJson = json['order_items'] as List<dynamic>?;
    log(orderItemsJson.toString()); // To check the orderItemsJson content

    List<OrderItemModel> orderItems = [];

    if (orderItemsJson != null) {
      orderItems = orderItemsJson
          .map((item) => OrderItemModel.fromJson(item as Map<String, dynamic>))
          .toList();
    }
    return OrderModel(
      id: json['id'],
      userId: json['user_id'],
      amount: json['amount'],
      status: json['status'],
      stripeSessionId: json['stripe_session_id'],
      sellerId: json['seller_id'],
      qrCodePath: json['qr_code_path'],
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
      confirmationToken: json['confirmation_token'],
      orderItems: orderItems,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'amount': amount,
      'status': status,
      'stripe_session_id': stripeSessionId,
      'seller_id': sellerId,
      'qr_code_path': qrCodePath,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
      'confirmation_token': confirmationToken,
      'order_items': orderItems.map((item) => item.toJson()).toList(),
    };
  }
}

class OrderItemModel {
  final int id;
  final int orderId;
  final int foodItemId;
  final int quantity;
  final String price;
  final DateTime createdAt;
  final DateTime updatedAt;
  final FoodItemModel? foodItem;

  OrderItemModel({
    required this.id,
    required this.orderId,
    required this.foodItemId,
    required this.quantity,
    required this.price,
    required this.createdAt,
    required this.updatedAt,
    this.foodItem,
  });

  factory OrderItemModel.fromJson(Map<String, dynamic> json) {
    return OrderItemModel(
      id: json['id'],
      orderId: json['order_id'],
      foodItemId: json['foodItem_id'],
      quantity: json['quantity'],
      price: json['price'],
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
      foodItem: json['food_item'] != null
          ? FoodItemModel.fromJson(json['food_item'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'order_id': orderId,
      'foodItem_id': foodItemId,
      'quantity': quantity,
      'price': price,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
      'food_item': foodItem,
    };
  }
}
