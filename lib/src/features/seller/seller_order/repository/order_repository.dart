import 'dart:convert';
import 'dart:developer';

import 'package:flutter_application_copcup/src/common/constants/static_data.dart';
import 'package:flutter_application_copcup/src/core/api_end_points.dart';
import 'package:flutter_application_copcup/src/core/api_helper.dart';
import 'package:flutter_application_copcup/src/features/seller/seller_order/model/order_model.dart';

class OrderRepository {
  ApiHelper _apiHelper = ApiHelper();

  Future<List<OrderModel>> getAllOrders() async {
    print("token is ${StaticData.accessToken}");
    try {
      final response = await _apiHelper.getRequest(
        endpoint: ApiEndpoints.allOrders,

        // authToken: StaticData.accessToken,
        authToken:
            "3|26ycKYeHDksdQT5D1xAzhIbHJufJWrGZcmR7JSiq48b2095a", //! A dummy toker, make sure to remove it
      );

      if (response.statusCode == 200) {
        final responseBody = jsonDecode(response.body);

        final data = responseBody['data'] as List;

        return data.map((e) => OrderModel.fromJson(e)).toList();
      } else {
        print("repository response is ${response.body}");
        return [];
      }
    } catch (e) {
      log('Error fetching Orders: $e');
      return [];
    }
  }

  //! Confrim Order
  Future<bool> confirmOrder({
    required int orderId,
    required String token,
  }) async {
    try {
      final data = {
        'order_id': orderId,
        'token': token,
      };
      final response = await _apiHelper.postRequest(
        // authToken: StaticData.accessToken,
        authToken:
            "3|26ycKYeHDksdQT5D1xAzhIbHJufJWrGZcmR7JSiq48b2095a", //! A dummy toker, make sure to remove it
        data: data,
        endpoint: "${ApiEndpoints.confirmOrder}",
      );

      if (response.statusCode == 200) {
        final responseBody = jsonDecode(response.body);
        final message = responseBody['message'];
        print(response);
        return true;
      } else {
        print(response.statusCode);
        return false;
      }
    } catch (e) {
      log('Error Confirm Order: $e');
      return false;
    }
  }

  //! Decline Order
  Future<bool> declineOrder({
    required int orderId,
  }) async {
    try {
      final data = {
        'order_id': orderId,
      };
      final response = await _apiHelper.postRequest(
        // authToken: StaticData.accessToken,
        authToken:
            "3|26ycKYeHDksdQT5D1xAzhIbHJufJWrGZcmR7JSiq48b2095a", //! A dummy toker, make sure to remove it
        data: data,
        endpoint: "${ApiEndpoints.declineOrder}",
      );

      if (response.statusCode == 200) {
        final responseBody = jsonDecode(response.body);
        final message = responseBody['message'];
        print(response);
        return true;
      } else {
        print(response.statusCode);
        return false;
      }
    } catch (e) {
      log('Error Decline Order: $e');
      return false;
    }
  }

  //! Order Ready
  Future<bool> orderReady({
    required int orderId,
  }) async {
    try {
      final response = await _apiHelper.postRequest(
        // authToken: StaticData.accessToken,
        authToken:
            "3|26ycKYeHDksdQT5D1xAzhIbHJufJWrGZcmR7JSiq48b2095a", //! A dummy toker, make sure to remove it
        // data: data,
        endpoint: "${ApiEndpoints.orderReady}/${orderId}",
      );

      if (response.statusCode == 200) {
        final responseBody = jsonDecode(response.body);
        final message = responseBody['message'];
        print(response);
        return true;
      } else {
        print(response.statusCode);
        return false;
      }
    } catch (e) {
      log('Error Ready Order: $e');
      return false;
    }
  }

  //! Order Limit
  Future<bool> orderLimit({
    required int orderLimit,
    required int eventId,
  }) async {
    try {
      final response = await _apiHelper.postRequest(
        // authToken: StaticData.accessToken,
        authToken:
            "3|26ycKYeHDksdQT5D1xAzhIbHJufJWrGZcmR7JSiq48b2095a", //! A dummy toker, make sure to remove it
        // data: data,
        endpoint: "${ApiEndpoints.orderLimit}/${eventId}",
      );

      if (response.statusCode == 200) {
        final responseBody = jsonDecode(response.body);
        final message = responseBody['message'];
        print(response);
        return true;
      } else {
        print(response.statusCode);
        return false;
      }
    } catch (e) {
      log('Error Order Limit: $e');
      return false;
    }
  }

  // //! Remove From Cart
  // Future<bool> removeFromCart({
  //   required int productId,
  // }) async {
  //   try {
  //     final response = await _apiHelper.deleteRequest(
  //       authToken: StaticData.accessToken,
  //       endpoint: "${ApiEndpoints.removeFromCart}/${productId}",
  //     );
  //     print("respoinse is ${response.body}");
  //     if (response.statusCode == 200) {
  //       final responseBody = jsonDecode(response.body);
  //       final message = responseBody['message'];
  //       print(response);
  //       return true;
  //     } else {
  //       print(response.statusCode);
  //       return false;
  //     }
  //   } catch (e) {
  //     log('Error Removing From Cart: $e');
  //     return false;
  //   }
  // }
}
