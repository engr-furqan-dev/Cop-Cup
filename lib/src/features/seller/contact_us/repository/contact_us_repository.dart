import 'dart:developer';

import 'package:flutter_application_copcup/src/common/constants/static_data.dart';
import 'package:flutter_application_copcup/src/core/api_end_points.dart';
import 'package:flutter_application_copcup/src/core/api_helper.dart';

class ContactUsRepositary {
  final ApiHelper _apiHelper = ApiHelper();

  Future<bool> contactUs(
    String email,
    String name,
    String message,
  ) async {
    final token = StaticData.accessToken;
    if (token == null || token.isEmpty) {
      throw Exception('Authorization token is missing or expired');
    }
    try {
      final data = {
        'name': name,
        'email': email,
        'message': message,
      };

      final response = await _apiHelper.postRequest(
        endpoint: ApiEndpoints.contactUs,
        data: data,
        authToken: token,
      );

      if (response.statusCode == 200) {
        log('Contact us submitted');

        return true;
      } else {
        log('Request failed with status ');
        return false;
      }
    } catch (e) {
      log('Error during registration: $e');
      return false;
    }
  }
}
