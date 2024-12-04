import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/static_data.dart';
import 'package:flutter_application_copcup/src/common/utils/custom_snack_bar.dart';
import 'package:flutter_application_copcup/src/features/responsible/responsible_auth/responsible_auth_repository/responsible_auth_repository.dart';

class ResponsibleAuthController extends ChangeNotifier {
  final ResponsibleRepository _repository = ResponsibleRepository();
  Future<void> registerresponsible({
    required BuildContext context,
    required String companyName,
    required String buinessType,
    required String phonenumber,
    required String address,
    required String kbisnumber,
    required Function(String message) onSuccess,
    required Function(String error) onError,
  }) async {
    try {
      final bool isRegistered = await _repository.registerResponsible(
          phonenumber, companyName, buinessType, kbisnumber, address);

      if (isRegistered) {
        onSuccess('Registration successful ');
      } else {
        onError('Registration failed ');
      }
    } catch (e) {
      log('Error in auth responsible: $e');
      onError('An unexpected error occurred: $e');
    }
  }

  Future<void> verifyOtp({
    required String email,
    required Function(String message) onSuccess,
    required Function(String error) onError,
    required BuildContext context,
    required String otpCode,
  }) async {
    try {
      log('Starting OTP verification for $otpCode');

      bool isOtpVerified = await _repository.verifyOtp(
        email: email,
        otpCode: otpCode,
      );

      if (isOtpVerified) {
        onSuccess('OTP has been verified');
      } else {
        onError('Invalid OTP, Please try again.');
      }
    } catch (e) {
      onError('Error: ${e.toString()}');
    }
  }
}
