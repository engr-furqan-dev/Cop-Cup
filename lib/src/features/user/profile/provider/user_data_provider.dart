import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/static_data.dart';
import 'package:flutter_application_copcup/src/common/utils/custom_snack_bar.dart';
import 'package:flutter_application_copcup/src/core/api_end_points.dart';
import 'package:flutter_application_copcup/src/core/api_helper.dart';
import 'package:flutter_application_copcup/src/models/user_professional_model.dart';
import 'package:loader_overlay/loader_overlay.dart';

class UserDataProvider extends ChangeNotifier {
  final ApiHelper _apiHelper = ApiHelper();

  UserProfessionalModel? _user;
  bool _isLoading = false;
  String? _errorMessage;

  UserProfessionalModel? get user => _user;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  bool _isUserLoading = false;
  bool get isUserLoading => _isUserLoading;

  //! Get All Users

  Future<void> getUsersData() async {
    _isUserLoading = true;
    notifyListeners();
    log('fetching user');
    _user = await getUser();
    if (_user != null) {
      log('data fetched');
    }
    _isUserLoading = false;
    notifyListeners();
    print(user);
  }

  Future<UserProfessionalModel?> getUser() async {
    try {
      final token = StaticData.accessToken;
      if (token == null || token.isEmpty) {
        throw Exception('Authorization token is missing or expired');
      }

      final response = await _apiHelper.getRequest(
        endpoint: ApiEndpoints.getUser + '/${StaticData.userId}',
        authToken: token,
      );

      if (response.statusCode == 200) {
        final responseBody = jsonDecode(response.body);
        _user = UserProfessionalModel.fromJson(responseBody['user']);

        return _user;
      } else {
        log('Failed to get user: ${response.statusCode}');
        return null;
      }
    } catch (e) {
      log('Error fetching user list: $e');
      return null;
    }
  }

  Future<UserProfessionalModel?> getUserById({required int userId}) async {
    try {
      // final token = StaticData.accessToken;

      final token =
          "3|26ycKYeHDksdQT5D1xAzhIbHJufJWrGZcmR7JSiq48b2095a"; //! A dummy token. make sure to remove it
      if (token == null || token.isEmpty) {
        throw Exception('Authorization token is missing or expired');
      }

      final response = await _apiHelper.getRequest(
        endpoint: ApiEndpoints.getUser + '/${userId}',
        authToken: token,
      );

      if (response.statusCode == 200) {
        final responseBody = jsonDecode(response.body);
        _user = UserProfessionalModel.fromJson(responseBody['user']);

        return _user;
      } else {
        log('Failed to get user: ${response.statusCode}');
        return null;
      }
    } catch (e) {
      log('Error fetching user list: $e');
      return null;
    }
  }

  Future<void> updateProfileControllerData(
      {required BuildContext context,
      required File profileimage,
      required String name,
      required String email,
      required String password,
      required String contact_number,
      required int id}) async {
    context.loaderOverlay.show();

    final bool result = await updateProfileRepoData(
      name: name,
      profileImage: profileimage,
      id: id,
      email: email,
      password: password,
      contact_number: contact_number,
    ).whenComplete(getUsersData);
    if (result) {
      context.loaderOverlay.hide();
      showSnackbar(message: "user updated successfully");
      notifyListeners();
    } else {
      context.loaderOverlay.hide();
      showSnackbar(message: "somthing went wrong", isError: true);
    }
  }

  Future<bool> updateProfileRepoData({
    required File profileImage,
    required int id,
    required String name,
    required String email,
    required String password,
    required String contact_number,
  }) async {
    try {
      final token = StaticData.accessToken;
      if (token == null || token.isEmpty) {
        throw Exception('Authorization token is missing or expired');
      }

      final data = {
        'name': name,
        'email': email,
        'password': password,
        'contact_number': contact_number,
      };

      final response = await _apiHelper.postFileRequest(
        authToken: token,
        data: data,
        endpoint: "${ApiEndpoints.updateProfile}/$id",
        file: profileImage,
        key: 'image',
      );

      final responseBody = await response.stream.bytesToString();
      log('Response Status Code: ${response.statusCode}');
      log('Response Body: $responseBody');

      if (response.statusCode == 200) {
        return true;
      } else {
        log('Failed to update profile. Status Code: ${response.statusCode}');
        return false;
      }
    } catch (e) {
      log('Error updating profile: $e');
      return false;
    }
  }
}
