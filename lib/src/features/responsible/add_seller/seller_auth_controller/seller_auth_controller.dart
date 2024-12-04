import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/features/responsible/add_seller/seller_auth_repository/seller_auth_repository.dart';

class SellerAuthController extends ChangeNotifier {
  final SellerAuthRepository sellerAuthRepository = SellerAuthRepository();
  Future<void> registerSellerAccount({
    required String name,
    required String surname,
    required String email,
    required String password,
    required BuildContext context,
    required int eventid,
    required Function(String message) onSuccess,
    required Function(String error) onError,
  }) async {
    try {
      log('Starting registration for: $email');

      final bool isRegistered = await sellerAuthRepository.registerSeller(
        name,
        surname,
        email,
        password,
        eventid,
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

  Future<void> verifyOtp({
    required String email,
    required Function(String message) onSuccess,
    required Function(String error) onError,
    required BuildContext context,
    required String otpCode,
  }) async {
    try {
      log('Starting OTP verification for $otpCode');

      bool isOtpVerified = await sellerAuthRepository.verifyOtp(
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
