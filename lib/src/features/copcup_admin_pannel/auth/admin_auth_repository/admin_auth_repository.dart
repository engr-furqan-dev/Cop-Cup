import 'dart:developer';
import 'package:flutter_application_copcup/src/common/constants/static_data.dart';
import 'package:flutter_application_copcup/src/core/api_end_points.dart';
import 'package:flutter_application_copcup/src/core/api_helper.dart';
import 'package:http/http.dart' as http;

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
        log('OTP verified successfully');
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
    final token = StaticData.accessToken;
    if (token == null || token.isEmpty) {
      throw Exception('Authorization token is missing or expired');
    }
    try {
      final data = {
        'email': email,
        'password': password,
      };

      final response = await _apiHelper.postRequest(
        endpoint: ApiEndpoints.adminLogin,
        data: data,
        authToken: token,
      );
      log('Response Status Code: ${response.statusCode}');
      log('Response Body: ${response.body}');

      if (response.statusCode == 200) {
        log('Login successful for $email');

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
