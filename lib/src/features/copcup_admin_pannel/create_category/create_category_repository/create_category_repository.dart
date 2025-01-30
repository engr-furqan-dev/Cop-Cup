import 'dart:developer';
import 'dart:typed_data';

import 'package:flutter_application_copcup/src/common/constants/static_data.dart';
import 'package:flutter_application_copcup/src/core/api_end_points.dart';
import 'package:flutter_application_copcup/src/core/api_helper.dart';

class CreateCategoryRepository {
  static ApiHelper apiHelper = ApiHelper();
  static Future<bool> createEventCatrgory({
    required String categoryName,
    required Uint8List image,
  }) async {
    final response = await apiHelper.postFileRequest(
        endpoint: ApiEndpoints.createCategory,
        key: 'image',
        imagepath: image,
        authToken: StaticData.accessToken,
        data: {
          'category_name': categoryName,
        });

    final responseBody = await response.stream.bytesToString();
    log('the create event response is this ${response.statusCode}');
    log('the create event response is this ${responseBody}');
    if (response.statusCode == 200 && response.statusCode == 201) {
      log('apis is hit successfully ------------${response.statusCode}\n------------${responseBody}');
      return true;
    } else {
      return false;
    }
  }

  static Future<bool> getCategoryData() async {
    final response = await apiHelper.getRequest(
        endpoint: ApiEndpoints.getCategory, authToken: StaticData.accessToken);
    log('---response of getapi category ${response.statusCode}');
    log('---response of getapi category ${response.body}');
    if (response.statusCode == 200) {
      log('---response of getapi category ${response.body}');

      return true;
    } else {
      return false;
    }
  }
}
