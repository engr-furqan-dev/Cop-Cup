import 'dart:io';
import 'package:flutter/material.dart';
import '../repository/add_food_catagory_repository.dart';

class FoodCategoryController {
  final FoodCategoryRepository _foodrepository = FoodCategoryRepository();

  Future<void> addFoodCategory({
    required String categoryName,
    required File image,
    required Function(String) onSuccess,
    required Function(String) onError,
  }) async {
    // Validate category name
    if (categoryName.trim().isEmpty) {
      onError('Category name cannot be empty.');
      return;
    }

    // Validate image
    if (image == null) {
      onError('Please provide an image.');
      return;
    }

    try {
      // Upload the image and get the URL
      final imageUrl = await _foodrepository.uploadImage(image);

      // Add the category using the repository
      await _foodrepository.addCategory(
        categoryName: categoryName,
        imageUrl: imageUrl,
      );

      // Invoke success callback
      onSuccess('Category added successfully!');
    } catch (e) {
      // Handle errors and invoke error callback
      onError('Failed to add category: $e');
    }
  }
}
