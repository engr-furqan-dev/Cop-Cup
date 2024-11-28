import 'dart:convert';
import 'dart:developer';

import 'package:flutter_application_copcup/src/core/api_end_points.dart';
import 'package:flutter_application_copcup/src/core/api_helper.dart';

import 'package:shared_preferences/shared_preferences.dart';

class ResponsibleRepository {
  final ApiHelper _apiHelper = ApiHelper();
  Future<bool> registerResponsible(
    String managerName,
    String email,
    String companyName,
    String buinessType,
    String address,
    String phonenumber,
    String kbisnumber,
    int userid,
  ) async {
    try {
      final data = {
        'manager_name': managerName,
        'email': email,
        'company_name': companyName,
        'business_type': buinessType,
        'phone_number': phonenumber,
        'address': address,
        'kbis_number': kbisnumber,
        'userid': userid,
      };
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('data', json.encode(data));
      log('responsible data saved ');

      final response = await _apiHelper.postRequest(
        endpoint: ApiEndpoints.addProfessionalAccount,
        data: data,
      );

      if (response.statusCode == 200) {
        log('Regsiter succesfully');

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
