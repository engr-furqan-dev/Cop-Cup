class FoodItem {
  String name;
  String image;
  int foodCategoryId;
  int eventId;
  double price;
  bool isAlcoholic;
  String description;
  DateTime startTime;
  DateTime endTime;

  FoodItem({
    required this.name,
    required this.image,
    required this.foodCategoryId,
    required this.eventId,
    required this.price,
    required this.isAlcoholic,
    required this.description,
    required this.startTime,
    required this.endTime,
  });

  factory FoodItem.fromJson(Map<String, dynamic> json) {
    return FoodItem(
      name: json['name'] ?? '',
      image: json['image'] ??
          'https://upload.wikimedia.org/wikipedia/commons/6/65/No-Image-Placeholder.svg',
      foodCategoryId: json['food_category_id'] ?? 0,
      eventId: json['event_id'] ?? 0,
      price: (json['price'] ?? 0).toDouble(),
      isAlcoholic: json['is_alcoholic'] ?? false,
      description: json['description'] ?? '',
      startTime: DateTime.tryParse(json['start_time'] ?? '') ?? DateTime.now(),
      endTime: DateTime.tryParse(json['end_time'] ?? '') ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'image': image,
      'food_category_id': foodCategoryId,
      'event_id': eventId,
      'price': price,
      'is_alcoholic': isAlcoholic,
      'description': description,
      'start_time': startTime.toIso8601String(),
      'end_time': endTime.toIso8601String(),
    };
  }

  static fromMap(Map<String, dynamic> foodItem) {}
}
