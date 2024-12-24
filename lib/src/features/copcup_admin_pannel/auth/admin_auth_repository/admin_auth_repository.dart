import 'dart:convert';
import 'dart:developer';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_application_copcup/src/common/constants/static_data.dart';
import 'package:flutter_application_copcup/src/common/utils/shared_preference_helper.dart';
import 'package:flutter_application_copcup/src/core/api_end_points.dart';
import 'package:flutter_application_copcup/src/core/api_helper.dart';
import 'package:http/http.dart' as http;
import 'dart:html' as html;

class AdminAuthRepository {
  final ApiHelper _apiHelper = ApiHelper();

  Future<bool> verifyOtp({
    required String otpCode,
    required String email,
  }) async {
    try {
      final data = {
        'otp': otpCode,
        'email': email,
      };

      log('REQUEST DATA: $data');
      final response = await _apiHelper.postRequest(
        endpoint: ApiEndpoints.verifyAdminOtp,
        data: data,
      );

      log('RESPONSE STATUS CODE: ${response.statusCode}');
      log('RESPONSE BODY: ${response.body}');

      if (response.statusCode == 200) {
        final responseBody = jsonDecode(response.body);
        log('OTP verified successfully');
        String accessToken = responseBody['access_token'];
        int userId = responseBody['user']['id'];
        log(userId.toString());
        StaticData.isLoggedIn = true;
        StaticData.accessToken = accessToken;
        StaticData.userId = userId;

        // Save access token to localStorage (web-specific)
        html.window.localStorage['accessToken'] = accessToken;
        html.window.localStorage['userId'] = userId.toString();

        return true;
      } else {
        log('Failed to verify OTP: ${response.body}');
        return false;
      }
    } catch (e) {
      log('Error verifying OTP: $e');
      return false;
    }
  }

  Future<bool> loginAdmin({
    required String email,
    required String password,
  }) async {
    try {
      final data = {
        'email': email,
        'password': password,
      };

      final response = await _apiHelper.postRequest(
        endpoint: ApiEndpoints.adminLogin,
        data: data,
      );
      log('Response Status Code: ${response.statusCode}');
      log('Response Body: ${response.body}');

      if (response.statusCode == 200) {
        final responseBody = jsonDecode(response.body);

        return true;
      } else {
        log('Login failed: ${response.body}');
        return false;
      }
    } catch (e) {
      log('Login error: $e');
      return false;
    }
  }
}
