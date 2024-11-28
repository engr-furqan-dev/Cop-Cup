import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/features/responsible/responsible_auth/responsible_auth_repository/responsible_auth_repository.dart';

class ResponsibleAuthController extends ChangeNotifier {
  final ResponsibleRepository _repository = ResponsibleRepository();
  Future<void> registerresponsible({
    required String managerName,
    required String email,
    required String companyName,
    required String buinessType,
    required String phonenumber,
    required String address,
    required String kbisnumber,
    required int userid,
    required Function(String message) onSuccess,
    required Function(String error) onError,
  }) async {
    try {
      log('Starting registration for: $email');

      final bool isRegistered = await _repository.registerResponsible(
        managerName,
        email,
        phonenumber,
        companyName,
        buinessType,
        kbisnumber,
        address,
        userid,
      );

      if (isRegistered) {
        onSuccess('Registration successful for $email');
      } else {
        onError('Registration failed for $email');
      }
    } catch (e) {
      log('Error in auth responsible: $e');
      onError('An unexpected error occurred: $e');
    }
  }
}
