import 'dart:convert';
import 'dart:developer';
import 'package:flutter_application_copcup/src/common/constants/static_data.dart';
import 'package:flutter_application_copcup/src/core/api_end_points.dart';
import 'package:flutter_application_copcup/src/core/api_helper.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/user_management/model/all_users_model.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/user_management/model/incoming_request_model.dart';

class UserManageRepository {
  final ApiHelper _apiHelper = ApiHelper();

  Future<List<AllUsersModel>> getAllUsers() async {
    try {
      final response = await _apiHelper.getRequest(
        endpoint: ApiEndpoints.getAllUsers,
        authToken: StaticData.accessToken,
      );

      log('Response Status: ${response.statusCode}');
      if (response.statusCode == 200) {
        final responseBody = jsonDecode(response.body);
        log('Response Body: $responseBody');

        if (responseBody['success'] == true && responseBody['data'] != null) {
          final List data = responseBody['data'];

          // Returning the mapped data to AllUsersModel
          return data
              .map((userJson) => AllUsersModel.fromJson(userJson))
              .toList();
        } else {
          log('Error: Invalid data structure or empty data');
          return [];
        }
      } else {
        log('Failed to get users. Status code: ${response.statusCode}');
        return [];
      }
    } catch (e) {
      log('Error fetching users: $e');
      return [];
    }
  }

  Future<List<IncomingRequestModel>> getAllIncomingRequests() async {
    try {
      final response = await _apiHelper.getRequest(
        endpoint: ApiEndpoints.incomingRequestProfessional,
        authToken: StaticData.accessToken,
      );

      log('Response Status: ${response.statusCode}');
      if (response.statusCode == 200) {
        final responseBody = jsonDecode(response.body);
        log('Response Body: $responseBody');

        if (responseBody['success'] == true && responseBody['data'] != null) {
          final List data = responseBody['data'];

          return data
              .map((userJson) => IncomingRequestModel.fromJson(userJson))
              .toList();
        } else {
          log('Error: Invalid data structure or empty data');
          return [];
        }
      } else {
        log('Failed to get users. Status code: ${response.statusCode}');
        return [];
      }
    } catch (e) {
      log('Error fetching users: $e');
      return [];
    }
  }

  Future<bool> approveProfessionalrequests({required String id}) async {
    try {
      final response = await _apiHelper.getRequest(
          endpoint: "${ApiEndpoints.approveRequestProfessional}/$id",
          authToken: StaticData.accessToken);

      if (response.statusCode == 200) {
        return true;
      } else {
        return false;
      }
    } catch (e) {
      log('Approved not: $e');
      return true;
    }
  }
}
