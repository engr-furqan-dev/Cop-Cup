import 'dart:convert';
import 'dart:developer';

import 'package:flutter_application_copcup/src/common/constants/static_data.dart';
import 'package:flutter_application_copcup/src/core/api_end_points.dart';
import 'package:flutter_application_copcup/src/core/api_helper.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/settings/promo_codes/model/promo_code_model.dart';

class PromoCodeRepository {
  ApiHelper _apiHelper = ApiHelper();
  Future<bool> createPromoCode({
    required String code_name,
    required String max_limit,
    required String category,
    required String expiry,
  }) async {
    try {
      final data = {
        'code_name': code_name,
        'max_limit': max_limit,
        'category': category,
        'expiry': expiry,
      };
      final response = await _apiHelper.postRequest(
        authToken: StaticData.accessToken,
        data: data,
        endpoint: ApiEndpoints.createPromoCodes,
      );

      if (response.statusCode == 200) {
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

  Future<List<PromoCodeModel>> getAllPromoCodes() async {
    try {
      final response = await _apiHelper.getRequest(
        endpoint: ApiEndpoints.allPromoCodes,
      );

      if (response.statusCode == 200) {
        final responseBody = jsonDecode(response.body);
        final List data = responseBody['data'];

        return data.map((e) => PromoCodeModel.fromJson(e)).toList();
      } else {
        return [];
      }
    } catch (e) {
      log('Error fetching promo codes: $e');
      return [];
    }
  }
}
