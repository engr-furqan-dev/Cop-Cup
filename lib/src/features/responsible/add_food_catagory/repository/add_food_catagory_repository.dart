import 'dart:convert';
import 'dart:developer';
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
        if (!json.containsKey('image')) {
          throw Exception('Image URL not returned by the server.');
        }
        return json['image'];
      } else {
        throw Exception(
            'Image upload failed with status: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Image upload failed: $e');
    }
  }

  static Future<bool> uploadFoodItem({
    required String imagePath,
    required String name,
  }) async {
    File? file = File(imagePath);

    try {
      var stream = http.ByteStream(file.openRead());
      stream.cast();
      var length = await file.length();

      var foodItemPostUrl = Uri.parse(
          '${ApiEndpoints.baseUrl}${ApiEndpoints.createFoodCatagory}');

      var request = http.MultipartRequest('POST', foodItemPostUrl);

      request.fields['category_name'] = name;

      var multiports = http.MultipartFile('image', stream, length,
          filename: file.path.split('/').last);
      request.files.add(multiports);

      request.headers['Authorization'] = 'Bearer YOUR_API_TOKEN'; // Optional
      log('Uploading food item with file size: ${await file.length()} bytes');

      var response = await request.send();

      if (response.statusCode >= 200 && response.statusCode < 300) {
        log('Food item uploaded successfully');
        return true;
      } else {
        log('Failed to upload food item. Status code: ${response.statusCode}');
        return false;
      }
    } on http.ClientException catch (e) {
      log('ClientException: $e');
      return false;
    } on SocketException catch (e) {
      log('SocketException: $e');
      return false;
    } catch (e) {
      log('Unexpected error: $e');
      return false;
    }
  }
}
