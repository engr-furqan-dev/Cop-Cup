import 'dart:convert';
import 'dart:developer';

import 'package:flutter_application_copcup/src/core/api_end_points.dart';
import 'package:flutter_application_copcup/src/core/api_helper.dart';
import 'package:flutter_application_copcup/src/features/common_apis/model/event_model.dart';

class EventCategoryRepository {
  ApiHelper _apiHelper = ApiHelper();

  Future<List<EventCategoryModel>> getAllEventCategory() async {
    try {
      final response = await _apiHelper.getRequest(
        endpoint: ApiEndpoints.allEventsCategory,
      );

      if (response.statusCode == 200) {
        final responseBody = jsonDecode(response.body);
        final List data = responseBody['data'];

        return data
            .map(
              (e) => EventCategoryModel.fromJson(e),
            )
            .toList();
      } else {
        // final message = response.body ?? "Failed to send OTP";
        // log('Failed to send OTP: $message');
        // return OtpResponse(success: false, mesage: message);
        return [];
      }
    } catch (e) {
      log('Error fetching Events: $e');
      return [];
    }
  }
}
