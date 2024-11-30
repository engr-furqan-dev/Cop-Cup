import 'dart:convert';
import 'dart:developer';

import 'package:flutter_application_copcup/src/core/api_end_points.dart';
import 'package:flutter_application_copcup/src/core/api_helper.dart';
import 'package:flutter_application_copcup/src/features/seller/delivery_charges/model/delivery_charges_model.dart';

class DeliveryChargesRepository {
  ApiHelper _apiHelper = ApiHelper();

  Future<List<DeliveryChargesModel>> getDeliveryCharges() async {
    try {
      final response = await _apiHelper.getRequest(
        endpoint: ApiEndpoints.deliveryCharges,
      );

      if (response.statusCode == 200) {
        final responseBody = jsonDecode(response.body);

        final data = responseBody['data'];

        return data.map((e) => DeliveryChargesModel.fromJson(e)).toList();
      } else {
        print("repository response is $response");
        return [];
      }
    } catch (e) {
      log('Error fetching Delivery Charges: $e');
      return [];
    }
  }
}
