import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/features/seller/contact_us/repository/contact_us_repository.dart';

class ContactUsController extends ChangeNotifier {
  final ContactUsRepositary _repository = ContactUsRepositary();
  Future<void> contactUs({
    required String name,
    required String email,
    required String message,
    required Function(String message) onSuccess,
    required Function(String error) onError,
  }) async {
    try {
      log('Starting registration for: $email');

      final bool isSucess = await _repository.contactUs(
        email,
        email,
        message,
      );

      if (isSucess) {
        onSuccess('Registration successful for $email');
      } else {
        onError('Registration failed for $email');
      }
    } catch (e) {
      log('Error in AuthController: $e');
      onError('An unexpected error occurred: $e');
    }
  }
}
