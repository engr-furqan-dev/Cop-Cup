import 'package:flutter_application_copcup/src/models/food_item_model.dart';
import 'package:flutter_application_copcup/src/features/responsible/add_food_item/repository/food_item_repository.dart';

class FoodItemController {
  final FoodItemRepository repository;

  FoodItemController(this.repository);

  Future<bool> addItem(FoodItem item) async {
    try {
      return await repository.addFoodItem(item);
    } catch (e) {
      print('Error adding item: $e');
      return false;
    }
  }
}
