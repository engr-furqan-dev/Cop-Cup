import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_application_copcup/src/common/constants/static_data.dart';
import 'package:flutter_application_copcup/src/common/utils/shared_preference_helper.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/auth/admin_auth_repository/admin_auth_repository.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/html_helper/local_storage_helper.dart';

class AdminAuthControllers extends ChangeNotifier {
  final AdminAuthRepository _repository = AdminAuthRepository();

  Future<void> verifyAdminOtp({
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
        StaticData.isLoggedIn;
        SharedPrefHelper.saveBool(isLoggedInText, true);
      } else {
        onError('Invalid OTP, Please try again.');
      }
    } catch (e) {
      onError('Error: ${e.toString()}');
    }
  }

  bool _isLoading = false;
  String? _errorMessage;

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  bool _isUserLoading = false;
  bool get isUserLoading => _isUserLoading;

  Future<void> loginAdmin({
    required String email,
    required String password,
    required Function(String message) onSuccess,
    required Function(String error) onError,
  }) async {
    try {
      _isLoading = true;
      notifyListeners();

      log('Logging in user: $email');

      bool isLogin = await _repository.loginAdmin(
        email: email,
        password: password,
      );

      if (isLogin) {
        onSuccess('Login Successful!');
      } else {
        onError(
            'Failed to login. Please check your credentials and try again.');
      }
    } catch (e) {
      log('Error during login: $e');
      onError('An error occurred: ${e.toString()}');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
