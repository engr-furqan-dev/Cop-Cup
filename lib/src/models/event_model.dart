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
  final DateTime? startDate;
  final DateTime? endDate;

  // Constructor
  EventModel({
    required this.endDate,
    required this.startDate,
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
      startDate: json['start_date'] != null
          ? DateTime.tryParse(json['start_date'] as String)
          : null,
      endDate: json['end_date'] != null
          ? DateTime.tryParse(json['end_date'] as String)
          : null,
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
      'end_date': endDate,
      'start_date': startDate,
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
