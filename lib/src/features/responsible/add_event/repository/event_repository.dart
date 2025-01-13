import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'package:flutter_application_copcup/src/common/constants/static_data.dart';
import 'package:flutter_application_copcup/src/core/api_end_points.dart';
import 'package:flutter_application_copcup/src/core/api_helper.dart';
import 'package:flutter_application_copcup/src/models/event_model.dart';
import 'package:flutter_application_copcup/src/models/specific_event_details.dart';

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
    } catch (e, stc) {
      log('Error fetching Events: $e,\n$stc');
      return [];
    }
  }

  Future<List<EventModel>> getSpecificCatagoryEvents() async {
    try {
      final response = await _apiHelper.getRequest(
        endpoint: ApiEndpoints.specificCatagoryEvents,
      );

      if (response.statusCode == 200) {
        final responseBody = jsonDecode(response.body);
        final List data = responseBody['data'];

        return data.map((e) => EventModel.fromJson(e)).toList();
      } else {
        return [];
      }
    } catch (e, stc) {
      log('Error fetching Events: $e,\n$stc');
      return [];
    }
  }

  Future<List<EventModel>> getUserEvents() async {
    try {
      final response = await _apiHelper.getRequest(
        endpoint: ApiEndpoints.userEvents,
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

  Future<EventResponse> getEventDetails(int id) async {
    try {
      final token = StaticData.accessToken;

      if (token == null || token.isEmpty) {
        throw Exception('Authorization token is missing or expired');
      }

      final response = await _apiHelper.getRequest(
        endpoint: '${ApiEndpoints.events}$id/${ApiEndpoints.details}',
        authToken: token,
      );

      if (response.statusCode == 200) {
        final responseBody = jsonDecode(response.body);
        log('Response Body: $responseBody');

        return EventResponse.fromJson(responseBody);
      } else {
        log('Failed to get event details: ${response.statusCode}');
        throw Exception('Failed to fetch event details');
      }
    } catch (e) {
      log('Error fetching event details: $e');
      rethrow;
    }
  }

  Future<bool> addEvent({
    required String event_name,
    required File image,
    required String address,
    required List<String> days,
    required String description,
    required int event_category_id,
    required String start_Date,
    required String end_Date,
  }) async {
    try {
      final data = {
        'event_name': event_name,
        'event_category_id': event_category_id.toString(),
        'address': address,
        'description': description,
        'days': jsonEncode(days),
        'start_date': start_Date,
        'end_date': end_Date,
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

  Future<bool> updateEvent({
    required String event_name,
    required File image,
    required String address,
    required List<String> days,
    required String description,
    required int event_category_id,
    required int id,
    required String start_Date,
    required String end_Date,
  }) async {
    try {
      final token = StaticData.accessToken;
      if (token == null || token.isEmpty) {
        throw Exception('Authorization token is missing or expired');
      }

      final data = {
        'event_name': event_name,
        'event_category_id': event_category_id.toString(),
        'address': address,
        'description': description,
        'days': days.toString(),
        '_method': 'put',
        'start_date': start_Date,
        'end_date': end_Date,
      };
      final response = await _apiHelper.postFileRequest(
        authToken: token,
        data: data,
        endpoint: "${ApiEndpoints.updateEvent}/$id",
        file: image,
        key: 'image',
      );

      // Log response details
      final responseBody = await response.stream.bytesToString();
      log('Response Status Code: ${response.statusCode}');
      log('Response Body: $responseBody');

      if (response.statusCode == 200 || response.statusCode == 204) {
        log('event updated successfully');
        return true;
      } else {
        log('Failed to update event: ${response.statusCode}');
        return false;
      }
    } catch (e) {
      log('Error updating event: $e');
      return false;
    }
  }

  Future<bool> deleteEvent({required String id}) async {
    try {
      final token = StaticData.accessToken;
      if (token == null || token.isEmpty) {
        throw Exception('Authorization token is missing or expired');
      }

      final response = await _apiHelper.deleteRequest(
        endpoint: "${ApiEndpoints.deleteEvent}$id",
        authToken: token,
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
