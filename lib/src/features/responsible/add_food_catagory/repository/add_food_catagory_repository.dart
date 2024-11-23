import 'dart:convert';
import 'dart:io';
import 'package:flutter_application_copcup/src/core/api_end_points.dart';
import 'package:http/http.dart' as http;

class FoodCategoryRepository {
  Future<String> uploadImage(File image) async {
    try {
      var request = http.MultipartRequest(
        'POST',
        Uri.parse(ApiEndpoints.createFoodCatagory),
      );
      request.files.add(await http.MultipartFile.fromPath('file', image.path));

      var response = await request.send();
      if (response.statusCode == 200) {
        var responseData = await response.stream.bytesToString();
        var json = jsonDecode(responseData);
        return json['imageUrl'];
      } else {
        throw Exception(
            'Image upload failed with status: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Image upload failed: $e');
    }
  }

  Future<void> addCategory({
    required String categoryName,
    required String imageUrl,
  }) async {
    try {
      final response = await http.post(
        Uri.parse(ApiEndpoints.createFoodCatagory),
        headers: {
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          'category_name': categoryName,
          'image': imageUrl,
        }),
      );

      if (response.statusCode != 200) {
        throw Exception(
            'Failed to add category. Status: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Failed to add category: $e');
    }
  }
}
