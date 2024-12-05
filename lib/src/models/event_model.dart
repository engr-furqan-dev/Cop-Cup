import 'dart:convert';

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
      days: json['days'] != null
          ? List<String>.from(json['days'])
          : null, // Decode the JSON array stored as a string
      description: json['description'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
    );
  }

  // Method to convert an Event object to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'image': image,
      'event_name': eventName,
      'event_category_id': eventCategoryId,
      'address': address,
      'days': jsonEncode(days), // Encode the List<String> to JSON format
      'description': description,
      'created_at': createdAt,
      'updated_at': updatedAt,
    };
  }
}
