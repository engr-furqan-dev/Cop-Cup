import 'dart:io';
import 'package:flutter_application_copcup/src/models/food_item_model.dart';
import 'package:http/http.dart' as http;

class FoodItemRepository {
  final String baseUrl;

  FoodItemRepository(this.baseUrl);

  Future<bool> addFoodItem(FoodItem item) async {
    final url =
        Uri.parse('$baseUrl/food-items'); // Replace with your API endpoint
    final request = http.MultipartRequest('POST', url);

    // Add fields
    request.fields['name'] = item.name;
    request.fields['food_category_id'] = item.foodCategoryId.toString();
    request.fields['event_id'] = item.eventId.toString();
    request.fields['price'] = item.price.toString();
    request.fields['is_alcoholic'] = item.isAlcoholic.toString();
    request.fields['description'] = item.description;
    request.fields['start_time'] = item.startTime.toIso8601String();
    request.fields['end_time'] = item.endTime.toIso8601String();

    // Add image
    request.files.add(await http.MultipartFile.fromPath(
      'image',
      item.image,
    ));

    try {
      final response = await request.send();
      if (response.statusCode == 201) {
        return true;
      } else {
        print('Failed to add item: ${response.statusCode}');
        return false;
      }
    } catch (e) {
      print('Error adding item: $e');
      return false;
    }
  }
}
