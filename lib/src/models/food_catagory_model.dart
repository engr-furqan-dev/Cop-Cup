class FoodCategory {
  int id;
  String categoryName;
  String image;

  FoodCategory({
    required this.id,
    required this.categoryName,
    required this.image,
  });

  factory FoodCategory.fromJson(Map<String, dynamic> json) {
    return FoodCategory(
      id: json['id'] ?? 0,
      categoryName: json['category_name'] ?? '',
      image: json['image'] ??
          'https://upload.wikimedia.org/wikipedia/commons/6/65/No-Image-Placeholder.svg',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'category_name': categoryName,
      'image': image,
    };
  }

  static fromMap(Map<String, dynamic> foodCategory) {}
}
