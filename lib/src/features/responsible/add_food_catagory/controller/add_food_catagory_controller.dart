import 'dart:io';
import 'package:flutter_application_copcup/src/features/responsible/add_food_catagory/repository/add_food_catagory_repository.dart';

class FoodCategoryController {
  final FoodCategoryRepository foodCategoryRepository =
      FoodCategoryRepository();

  Future<void> addFoodCategory({
    required String categoryName,
    required File image,
    required Function(String) onSuccess,
    required Function(String) onError,
  }) async {
    try {
      // Validate inputs
      if (categoryName.trim().isEmpty) {
        onError('Category name cannot be empty.');
        return;
      }

      if (image == null || !image.existsSync()) {
        onError('Please provide a valid image.');
        return;
      }

      final imageUrl = await foodCategoryRepository.uploadImage(image);

      final isCategoryAdded = await FoodCategoryRepository.uploadFoodItem(
        name: categoryName,
        imagePath: imageUrl,
      );

      if (isCategoryAdded) {
        onSuccess('Category added successfully!');
      } else {
        onError('Failed to add category.');
      }
    } catch (e) {
      onError('Error occurred: $e');
    }
  }
}
