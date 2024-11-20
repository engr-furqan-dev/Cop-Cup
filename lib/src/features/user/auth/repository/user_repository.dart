// user_repository.dart
import 'dart:convert' as convert;
import 'package:http/http.dart' as http;
import 'package:flutter_application_copcup/src/core/api_end_points.dart';
import 'package:flutter_application_copcup/src/models/user_model.dart';

class UserRepository {
  Future<String> postData(UserProfile usermodel) async {
    try {
      final response = await http.post(
        Uri.parse(ApiEndpoints.baseUrl),
        body: usermodel.toJson(),
      );

      if (response.statusCode == 302) {
        var url = response.headers['location'];
        if (url != null) {
          final redirectedResponse = await http.get(Uri.parse(url));
          return convert.jsonDecode(redirectedResponse.body)['status'];
        }
      }
      return convert.jsonDecode(response.body)['status'];
    } catch (e) {
      print(e);
      return 'error';
    }
  }

  Future<List<UserProfile>> getData() async {
    try {
      final response = await http.get(Uri.parse(ApiEndpoints.baseUrl));
      final jsonFeedback = convert.jsonDecode(response.body) as List;
      return jsonFeedback.map((json) => UserProfile.fromJson(json)).toList();
    } catch (e) {
      print(e);
      return [];
    }
  }
}
