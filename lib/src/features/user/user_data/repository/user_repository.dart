import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:flutter_application_copcup/src/core/api_end_points.dart';
import 'package:flutter_application_copcup/src/core/api_helper.dart';
import 'package:flutter_application_copcup/src/models/user_model.dart';

class UserRepository {
  final ApiHelper _apiHelper = ApiHelper();

  Future<UserProfile?> getUserData() async {
    try {
      final response = await _apiHelper.getRequest(
        endpoint: ApiEndpoints.login,
      );

      if (response.statusCode == 200) {
        return UserProfile.fromJson(
            jsonDecode(response.body) as Map<String, dynamic>);
      } else {
        log('Failed: ${response.body}');
        return null;
      }
    } catch (e) {
      log('Error: $e');
      return null;
    }
  }

  Future<bool> setUserProfileImage(File image, String accessToken) async {
    try {
      final response = await _apiHelper.postFileRequest(
          endpoint: ApiEndpoints.login,
          file: image,
          key: 'profile_image',
          authToken: accessToken);

      if (response.statusCode == 200) {
        return true;
      } else {
        log('Failed : ${response.statusCode}');
        return false;
      }
    } catch (e) {
      log('Error : $e');
      return false;
    }
  }

  Future<bool> updateUserAbout(
      String username,
      String name,
      String petType,
      String breed,
      int age,
      double weight,
      String about,
      String accessToken,
      File? image) async {
    try {
      final data = {
        'username': username,
        'name': name,
        "about": about,
        'dog_type': petType,
        'breed': breed,
        'age': age,
        "weight": weight,
      };

      if (image != null) {
        setUserProfileImage(image, accessToken);
      }
      final response = await _apiHelper.postRequest(
          endpoint: ApiEndpoints.login, data: data, authToken: accessToken);

      if (response.statusCode == 200) {
        return true;
      } else {
        return false;
      }
    } catch (e) {
      log('Error : $e');
      return false;
    }
  }

  Future<List<UserProfile>?> getAllUsersData({
    int page = 1,
    required String accessToken,
  }) async {
    const String baseUrl = ApiEndpoints.baseUrl;

    try {
      final response = await _apiHelper.getRequest(
          endpoint: '$baseUrl?page=$page', authToken: accessToken);

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body)['data']['data'] as List;
        return data.map((user) => UserProfile.fromJson(user)).toList();
      } else {
        log('Failed to fetch users: ${response.body}');
        return null;
      }
    } catch (e) {
      log('Error fetching users: $e');
      return null;
    }
  }
}
