import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'package:flutter_application_copcup/src/common/constants/static_data.dart';
import 'package:flutter_application_copcup/src/core/api_end_points.dart';
import 'package:flutter_application_copcup/src/core/api_helper.dart';
import 'package:flutter_application_copcup/src/models/food_item_model.dart';

class FoodItemRepository {
  ApiHelper _apiHelper = ApiHelper();

  Future<List<FoodItemModel>> getAllFoodItem() async {
    try {
      final token = StaticData.accessToken;
      if (token == null || token.isEmpty) {
        throw Exception('Authorization token is missing or expired');
      }

      final response = await _apiHelper.getRequest(
        endpoint: ApiEndpoints.allFoodItem,
        authToken: token,
      );

      if (response.statusCode == 200) {
        final responseBody = jsonDecode(response.body);
        final List data = responseBody['data'];

        return data.map((e) => FoodItemModel.fromJson(e)).toList();
      } else {
        log('Failed to get food categories: ${response.statusCode}');
        return [];
      }
    } catch (e) {
      log('Error fetching food categories: $e');
      return [];
    }
  }

  Future<bool> addFoodItem({
    required String name,
    required File image,
    required int foodcategoryid,
    required int eventid,
    required int price,
    required int is_alcoholic,
    required String description,
    required String start_time,
    required String end_time,
  }) async {
    try {
      final token = StaticData.accessToken;
      if (token == null || token.isEmpty) {
        throw Exception('Authorization token is missing or expired');
      }

      final data = {
        'name': name,
        'price': price.toString(),
        'is_alcoholic': is_alcoholic.toString(),
        'description': description,
        'start_time': start_time,
        'end_time': end_time,
        'event_id': eventid.toString(),
        'foodcategory_id': foodcategoryid.toString(),
      };

      final response = await _apiHelper.postFileRequest(
        authToken: token,
        data: data,
        endpoint: ApiEndpoints.createFoodItem,
        file: image,
        key: 'image',
      );

      final responseBody = await response.stream.bytesToString();
      log('Response Status Code: ${response.statusCode}');
      log('Response Body: $responseBody');

      return response.statusCode == 201;
    } catch (e) {
      log('Error adding food item: $e');
      return false;
    }
  }

  Future<bool> updateFoodItem({
    required String name,
    required File image,
    required int id,
    required int price,
    required int is_alcoholic,
    required String description,
    required String start_time,
    required String end_time,
    required int foodcategoryid,
    required int eventid,
  }) async {
    try {
      final token = StaticData.accessToken;
      if (token == null || token.isEmpty) {
        throw Exception('Authorization token is missing or expired');
      }

      final data = {
        'name': name,
        'price': price.toString(),
        'is_alcoholic': is_alcoholic.toString(),
        'description': description,
        'start_time': start_time,
        'end_time': end_time,
        'event_id': eventid.toString(),
        'foodcategory_id': foodcategoryid.toString(),
        '_method': 'put',
      };

      log('Request Data: $data');

      final response = await _apiHelper.postFileRequest(
        authToken: token,
        data: data,
        endpoint: "${ApiEndpoints.updateFoodItem}/$id",
        file: image,
        key: 'image',
      );

      final responseBody = await response.stream.bytesToString();
      log('Response Status Code: ${response.statusCode}');
      log('Response Body: $responseBody');

      if (response.statusCode == 200 || response.statusCode == 204) {
        log('Food item updated successfully');
        return true;
      } else {
        log('Failed to update food item: ${response.statusCode}');
        return false;
      }
    } catch (e) {
      log('Error updating food item: $e');
      return false;
    }
  }

  Future<bool> deleteFoodItem({required String id}) async {
    try {
      final response = await _apiHelper.deleteRequest(
        endpoint: "${ApiEndpoints.deleteFoodItem}/$id",
      );

      if (response.statusCode == 200) {
        return true;
      } else {
        return false;
      }
    } catch (e) {
      log('Error fetching Events: $e');
      return true;
    }
  }
}
