import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:flutter_application_copcup/src/common/constants/static_data.dart';
import 'package:flutter_application_copcup/src/core/api_end_points.dart';
import 'package:flutter_application_copcup/src/core/api_helper.dart';
import 'package:flutter_application_copcup/src/models/event_model.dart';

class EventRepository {
  ApiHelper _apiHelper = ApiHelper();

  Future<List<EventModel>> getAllEvents() async {
    try {
      final response = await _apiHelper.getRequest(
        endpoint: ApiEndpoints.allEvents,
      );

      if (response.statusCode == 200) {
        final responseBody = jsonDecode(response.body);
        final List data = responseBody['data'];

        return data.map((e) => EventModel.fromJson(e)).toList();
      } else {
        return [];
      }
    } catch (e) {
      log('Error fetching Events: $e');
      return [];
    }
  }

  Future<bool> addEvent({
    required String event_name,
    required File image,
    required String address,
    required List<String> days,
    required String description,
    required int event_category_id,
  }) async {
    try {
      final data = {
        'event_name': event_name,
        'event_category_id': event_category_id.toString(),
        'address': address,
        'description': description,
        'days': jsonEncode(days),
      };
      final response = await _apiHelper.postFileRequest(
        authToken: StaticData.accessToken,
        data: data,
        endpoint: ApiEndpoints.addEvent,
        file: image,
        key: 'image',
      );

      // Log response details
      final responseBody = await response.stream.bytesToString();
      log('Response Status Code: ${response.statusCode}');
      log('Response Body: $responseBody');

      if (response.statusCode == 201) {
        print(response);
        return true;
      } else {
        print(response.statusCode);
        return false;
      }
    } catch (e) {
      log('Error adding Event: $e');
      return false;
    }
  }

  Future<bool> updateEvent(
      {required String event_name,
      required File image,
      required String address,
      required List<String> days,
      required String description,
      required int event_category_id,
      required String id}) async {
    try {
      final data = {
        'event_name': event_name,
        'event_category_id': event_category_id,
        'address': address,
        'description': description,
        'days': days
      };
      final response = await _apiHelper.postFileRequest(
        authToken: StaticData.accessToken,
        data: {
          'event_name': event_name,
          'event_category_id': event_category_id.toString(),
          'address': address,
          'description': description,
          'days': days.toString(),
          'image': image.path
        },
        endpoint: "${ApiEndpoints.updateEvent}/$id",
        file: image,
        key: 'image',
      );

      // Log response details
      final responseBody = await response.stream.bytesToString();
      log('Response Status Code: ${response.statusCode}');
      log('Response Body: $responseBody');

      if (response.statusCode == 201) {
        print(response);
        return true;
      } else {
        print(response.statusCode);
        return false;
      }
    } catch (e) {
      log('Error adding Event: $e');
      return false;
    }
  }

  Future<bool> deleteEvent({required String id}) async {
    try {
      final response = await _apiHelper.deleteRequest(
        endpoint: "${ApiEndpoints.deleteEvent}/$id",
      );

      if (response.statusCode == 200) {
        // final responseBody = jsonDecode(response.body);
        // String message = responseBody['message'];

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
