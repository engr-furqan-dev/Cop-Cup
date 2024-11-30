import 'dart:convert';
import 'dart:developer';

import 'package:flutter_application_copcup/src/common/constants/static_data.dart';
import 'package:flutter_application_copcup/src/core/api_end_points.dart';
import 'package:flutter_application_copcup/src/core/api_helper.dart';

class PaymentRepository {
  final ApiHelper _apiHelper = ApiHelper();

  //! Make Payment
  Future<String> makePayment({
    required int orderId,
    required String coupanCode,
  }) async {
    try {
      final data = {
        'order_id': orderId,
        'coupon_code': coupanCode,
      };
      final response = await _apiHelper.postRequest(
        authToken: StaticData.accessToken,
        data: data,
        endpoint: "${ApiEndpoints.makePayment}",
      );

      if (response.statusCode == 200) {
        final responseBody = jsonDecode(response.body);
        final url = responseBody['url'];

        return url;
      } else {
        return 'Status Code ${response.statusCode}';
      }
    } catch (e) {
      log('Error making payment: $e');
      return 'Error making payment: $e';
    }
  }

  //! Payment Success
  Future<bool> paymentSuccess({
    required String sessionId,
  }) async {
    try {
      final response = await _apiHelper.postRequest(
        authToken: StaticData.accessToken,
        // data: data,
        endpoint: "${ApiEndpoints.paymentSuccess}/${sessionId}",
      );

      if (response.statusCode == 200) {
        final responseBody = jsonDecode(response.body);
        final data = responseBody['order'];
        print(data);
        return true;
      } else {
        return false;
      }
    } catch (e) {
      log('Error in payment: $e');
      return false;
    }
  }
}
