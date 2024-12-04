import 'dart:convert';
import 'dart:developer';

import 'package:flutter_application_copcup/src/common/constants/static_data.dart';
import 'package:flutter_application_copcup/src/core/api_end_points.dart';
import 'package:flutter_application_copcup/src/core/api_helper.dart';

class FavouritesRepository {
  ApiHelper _apiHelper = ApiHelper();

  // Fetch all favorites for a user
  Future<List<String>> getAllFavorites() async {
    try {
      final token = StaticData.accessToken;
      if (token == null || token.isEmpty) {
        throw Exception('Authorization token is missing or expired');
      }

      final response = await _apiHelper.getRequest(
        endpoint: ApiEndpoints.getAllFavorites,
        authToken: token,
      );

      if (response.statusCode == 200) {
        final responseBody = jsonDecode(response.body);
        final List data = responseBody['data'];

        return data.map((e) => e['event_id'].toString()).toList();
      } else {
        log('Failed to get favorites: ${response.statusCode}');
        return [];
      }
    } catch (e) {
      log('Error fetching favorites: $e');
      return [];
    }
  }

  // Add event to favorites
  Future<bool> addFavorite({required String eventId}) async {
    try {
      final token = StaticData.accessToken;
      if (token == null || token.isEmpty) {
        throw Exception('Authorization token is missing or expired');
      }

      final data = {'event_id': eventId};
      final response = await _apiHelper.postRequest(
        authToken: token,
        data: data,
        endpoint: ApiEndpoints.addtoFavourite,
      );

      if (response.statusCode == 200) {
        return true;
      } else {
        log('Failed to add to favorites: ${response.statusCode}');
        return false;
      }
    } catch (e) {
      log('Error adding to favorites: $e');
      return false;
    }
  }

  Future<bool> removeFavorite({required String eventId}) async {
    try {
      final token = StaticData.accessToken;
      if (token == null || token.isEmpty) {
        throw Exception('Authorization token is missing or expired');
      }

      final data = {'event_id': eventId};
      final response = await _apiHelper.deleteRequest(
        authToken: token,
        endpoint: ApiEndpoints.removeFromFavourite,
      );

      if (response.statusCode == 200) {
        return true;
      } else {
        log('Failed to remove from favorites: ${response.statusCode}');
        return false;
      }
    } catch (e) {
      log('Error removing from favorites: $e');
      return false;
    }
  }
}
