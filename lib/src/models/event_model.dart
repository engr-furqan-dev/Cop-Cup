import 'dart:convert';

import 'package:flutter_application_copcup/src/models/food_catagory_model.dart';

class EventModel {
  final int id;
  final String image;
  final String eventName;
  final int? eventCategoryId;
  final String address;
  final List<String>? days;
  final String description;
  final String? createdAt;
  final String? updatedAt;

  // Constructor
  EventModel({
    required this.id,
    required this.image,
    required this.eventName,
    required this.eventCategoryId,
    required this.address,
    required this.days,
    required this.description,
    required this.createdAt,
    required this.updatedAt,
  });

  // Factory method to create an Event object from JSON
  factory EventModel.fromJson(Map<String, dynamic> json) {
    return EventModel(
      id: json['id'],
      image: json['image'],
      eventName: json['event_name'],
      eventCategoryId: json['event_category_id'],
      address: json['address'],
      days: json['days'] is List ? List<String>.from(json['days']) : [],
      description: json['description'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'image': image,
      'event_name': eventName,
      'event_category_id': eventCategoryId,
      'address': address,
      'days': jsonEncode(days),
      'description': description,
      'created_at': createdAt,
      'updated_at': updatedAt,
    };
  }
}

class EventResponse {
  final bool success;
  final EventModel event;
  final List<FoodCatagoryModel> foodCategories;

  EventResponse({
    required this.success,
    required this.event,
    required this.foodCategories,
  });

  factory EventResponse.fromJson(Map<String, dynamic> json) {
    return EventResponse(
      success: json['success'],
      event: EventModel.fromJson(json['event']),
      foodCategories: (json['food_categories'] as List)
          .map((item) => FoodCatagoryModel.fromJson(item))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'event': event.toJson(),
      'food_categories': foodCategories.map((item) => item.toJson()).toList(),
    };
  }
}
