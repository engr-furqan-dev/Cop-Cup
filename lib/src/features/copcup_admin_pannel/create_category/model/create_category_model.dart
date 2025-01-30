class CreateCategoryModel {
  final String image;
  final String categoryName;

  CreateCategoryModel({
    required this.image,
    required this.categoryName,
  });

  // Convert object to JSON
  Map<String, dynamic> toJson() {
    return {
      "image": image,
      "category_name": categoryName,
    };
  }

  // Create object from JSON
  factory CreateCategoryModel.fromJson(Map<String, dynamic> json) {
    return CreateCategoryModel(
      image: json["image"],
      categoryName: json["category_name"],
    );
  }
}
