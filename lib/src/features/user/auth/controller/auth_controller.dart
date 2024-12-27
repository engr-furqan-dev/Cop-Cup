import 'dart:developer';
import 'dart:io';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_application_copcup/src/common/constants/static_data.dart';
import 'package:flutter_application_copcup/src/common/utils/shared_preference_helper.dart';
import 'package:flutter_application_copcup/src/features/user/auth/sign_up/helper/otp_response_helper.dart';
import 'package:flutter_application_copcup/src/features/user/auth/repository/auth_repository.dart';
import 'package:flutter_application_copcup/src/models/user_model.dart';
import 'package:flutter_application_copcup/src/routes/go_router.dart';
import 'package:go_router/go_router.dart';

class AuthController extends ChangeNotifier {
  final AuthRepositary _repository = AuthRepositary();

  String? _fcmToken;
  File? _image;
  File? get image => _image;
  UserProfile? _user;
  bool _isLoading = false;
  String? _errorMessage;

  UserProfile? get user => _user;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  bool _isUserLoading = false;
  bool get isUserLoading => _isUserLoading;

  Future<void> sendotp({
    required String email,
    required Function(String message) onSuccess,
    required Function(String error) onError,
    required BuildContext context,
  }) async {
    try {
      OtpResponse isOtpSent = await _repository.sendOtp(
        email: email,
      );
      if (isOtpSent.success) {
        onSuccess('OTP sent successfully to ${email}');
      } else {
        onError('${isOtpSent.mesage}');
      }
    } catch (e) {
      onError(e.toString());
    } finally {
      notifyListeners();
    }
  }

  Future<void> verifyOtp({
    required String countryCode,
    required String email,
    required String name,
    required String password,
    required String role,
    required String surName,
    required String contactNumber,
    required Function(String message) onSuccess,
    required Function(String error) onError,
    required BuildContext context,
    required String otpCode,
  }) async {
    try {
      log('Starting OTP verification for $otpCode');

      bool isOtpVerified = await _repository.verifyOtp(
        countryCode: countryCode,
        name: name,
        role: role,
        email: email,
        fcmToken: _fcmToken ?? '',
        password: password,
        otpCode: otpCode,
        surName: surName,
        contactNumber: contactNumber,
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

  Future<void> getFCMToken() async {
    _fcmToken = await FirebaseMessaging.instance.getToken();
  }

  bool _rememberMe = false;

  bool get rememberMe => _rememberMe;

  void toggleRememberMe() {
    _rememberMe = !_rememberMe;
    notifyListeners();
  }

  Future<void> loginUser({
    required String email,
    required String password,
    required Function(String message) onSuccess,
    required Function(String error) onError,
  }) async {
    try {
      _isLoading = true;
      notifyListeners();
      getFCMToken();

      log('Logging in user: $email');
      log('FCM Token: $_fcmToken');

      bool isLogin = await _repository.loginUser(
        email: email,
        password: password,
        fcmToken: _fcmToken ?? '',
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

  Future<void> sendOtptoforgetPassword({
    required String email,
    required Function(String message) onSuccess,
    required Function(String error) onError,
    required BuildContext context,
  }) async {
    try {
      OtpResponse isOtpSent = await _repository.sendOtptoforgetPassword(
        email: email,
      );
      if (isOtpSent.success) {
        onSuccess('OTP sent successfully to ${email}');
      } else {
        onError('${isOtpSent.mesage}');
      }
    } catch (e) {
      onError(e.toString());
    } finally {
      notifyListeners();
    }
  }

  Future<void> verifyOtpforgotPassword({
    required Function(String message) onSuccess,
    required String email,
    required Function(String error) onError,
    required BuildContext context,
    required String token,
  }) async {
    try {
      bool isOtpVerified = await _repository.verifyOtpforResetPassword(
        token: token,
        email: email,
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

  Future<void> resetPassword({
    required String email,
    required String token,
    required String newPassword,
    required BuildContext context,
    required Function(String message) onSuccess,
    required Function(String error) onError,
  }) async {
    try {
      final isSuccess = await _repository.resetPassword(
        email: email,
        token: token,
        newPassword: newPassword,
      );

      if (isSuccess) {
        onSuccess('Password reset successful!');
      } else {
        onError('Failed to reset password. Please try again.');
      }
    } catch (e) {
      log('Error during password reset: $e');
      onError('An unexpected error occurred. Please try again.');
    } finally {
      notifyListeners();
    }
  }

  Future<void> registerUser({
    required String email,
    required String password,
    required String contactNumber,
    required String name,
    required String surname,
    required String countryCode,
    required Function(String message) onSuccess,
    required Function(String error) onError,
  }) async {
    try {
      log('Starting registration for: $email');

      final bool isRegistered = await _repository.registerUser(
        email,
        password,
        contactNumber,
        _fcmToken ?? '',
        name,
        surname,
        countryCode,
      );

      if (isRegistered) {
        onSuccess('Registration successful for $email');
      } else {
        onError('Registration failed for $email');
      }
    } catch (e) {
      log('Error in AuthController: $e');
      onError('An unexpected error occurred: $e');
    }
  }

  Future<void> logout(
    BuildContext context,
  ) async {
    print('Logging out...');

    bool success = await _repository.logout();

    print('Logout success: $success');

    if (success) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Logout successful')),
      );
      context.pushReplacementNamed(AppRoute.sigInMethodSelectionPage);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Logout failed. Please try again.')),
      );
    }
  }

  User? _users;

  User? get users => _users;

  Future<bool> signInWithGoogle(BuildContext context, String role) async {
    try {
      // Attempt to sign in with Google
      _users = await _repository.signInWithGoogle();

      if (_users != null) {
        final String? token = await _users?.getIdToken(true);
        if (token != null) {
          // Token retrieved successfully, proceed with login
          await _repository.loginWithFirebaseAPI(token, role);
          log('Tokenid $token');
          return true; // Return true indicating successful sign-in
        } else {
          // Token retrieval failed
          throw Exception('Failed to retrieve Firebase token.');
        }
      } else {
        // Google sign-in failed (user is null)
        throw Exception('Google sign-in failed. User is null.');
      }
    } catch (e) {
      // Handle errors
      print('Error during Google sign-in: $e');

      // Show a user-friendly message
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content:
              Text('Something went wrong during sign-in. Please try again.'),
        ),
      );

      return false; // Return false indicating sign-in failed
    } finally {
      // Notify listeners (if needed)
      notifyListeners();
    }
  }

  Future<void> requestOtpDelete(
    BuildContext context,
    Function(String success) onSuccess,
    Function(String error) onError,
  ) async {
    bool success = await _repository.RequestOtpForDeletion();

    if (success) {
      onSuccess('Otp success');
    } else {
      onError('Error send otp  failed. Please try again.');
    }
  }

  Future<void> deleteUserProfile(
    BuildContext context,
    Function(String sucess) onSuccess,
    Function(String error) onError,
  ) async {
    bool success = await _repository.deleteUserProfile();

    if (success) {
      onSuccess('Delete Profile successfully');
    } else {
      onError('Error delete profile  failed. Please try again.');
    }
  }
}
