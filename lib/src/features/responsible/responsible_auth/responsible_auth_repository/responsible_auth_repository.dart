import 'package:flutter_application_copcup/src/core/api_end_points.dart';
import 'package:flutter_application_copcup/src/models/responsible_model.dart';
import 'package:http/http.dart' as http;

class ResponsibleRepository {
  Future<void> addProfessionalInfo(ResponsibleModel professionalInfo) async {
    try {
      final response = await http.post(
        Uri.parse(ApiEndpoints.addProfessionalAccount),
        body: professionalInfo.toJson(),
      );
      if (response.statusCode == 200) {
      } else {
        throw Exception('Failed to add professional info');
      }
    } catch (e) {
      throw Exception('Error: ${e.toString()}');
    }
  }
}
