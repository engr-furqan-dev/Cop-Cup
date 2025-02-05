import 'dart:developer';
import 'dart:io';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/main.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_application_copcup/src/common/constants/static_data.dart';
import 'package:flutter_application_copcup/src/common/utils/custom_snack_bar.dart';
import 'package:flutter_application_copcup/src/common/utils/shared_preference_helper.dart';
import 'package:flutter_application_copcup/src/features/user/auth/sign_up/helper/otp_response_helper.dart';
import 'package:flutter_application_copcup/src/features/user/auth/repository/auth_repository.dart';
import 'package:flutter_application_copcup/src/models/user_model.dart';
import 'package:flutter_application_copcup/src/routes/go_router.dart';
import 'package:loader_overlay/loader_overlay.dart';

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

  //! #####################  LOGIN ##########################
  Future<void> loginUser({
    required String email,
    required String password,
    required BuildContext context,
    required Function() onSuccess,
    // required Function(String error) onError,
  }) async {
    context.loaderOverlay.show();
    notifyListeners();
    try {
      getFCMToken();

      final response = await _repository.loginUser(
        email: email,
        password: password,
        fcmToken: _fcmToken ?? '',
      );

      response.fold((error) {
        showSnackbar(message: error, isError: true);
      }, (message) {
        onSuccess();
      });
    } catch (e) {
      log('Error during login: $e');
      showSnackbar(message: 'An error occurred. $e');
    } finally {
      context.loaderOverlay.hide();
      notifyListeners();
    }
  }

  //! #####################  FORGOT PASSWORD ################################

  Future<void> sendOtptoforgetPassword({
    required String email,
    required Function(String message) onSuccess,
    required Function(String error) onError,
    required BuildContext context,
  }) async {
    context.loaderOverlay.show();
    notifyListeners();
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
      context.loaderOverlay.hide();
      notifyListeners();
    }
  }

  //! #####################  VERIFY RESET OTP ################################
  Future<void> verifyOtpforgotPassword({
    required Function(String message) onSuccess,
    required Function(String error) onError,
    required BuildContext context,
    required String token,
    required String email,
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

  //! #####################  RESET PASSWORD ################################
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

  //! ###################### LOGOUT ######################
  Future<void> logout({
    required BuildContext context,
    required Function() onSuccess,
  }) async {
    print('Logging out...');

    final result = await _repository.logout();
    result.fold(
      (error) {
        showSnackbar(message: error, isError: true);
      },
      (sucess) {
        showSnackbar(message: sucess);
        StaticData.isLoggedIn = false;
        SharedPrefHelper.saveBool(isLoggedInText, false);
        onSuccess();
      },
    );
  }

  User? _users;

  User? get users => _users;

  //! ###################### GOOGLE SIGN IN ######################
  Future<bool> signInWithGoogle(BuildContext context, String role) async {
    try {
      // Attempt to sign in with Google
      _users = await _repository.signInWithGoogle();

      if (_users != null) {
        final String? token = await _users?.getIdToken(true);
        if (token != null) {
          // Token retrieved successfully, proceed with login
          await loginWithFirebaseAPI(
              token: token, role: role, context: context);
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

  //! ###################### FIREBASE LOGIN ######################
  Future<void> loginWithFirebaseAPI(
      {required String token,
      required String role,
      required BuildContext context}) async {
    try {
      context.loaderOverlay.show();
      notifyListeners();
      final response = await _repository.loginWithFirebaseAPI(token, role);

      response.fold(
        (error) {
          showSnackbar(message: error, isError: true);
        },
        (message) {
          if (role == 'professional') {
            MyAppRouter.clearAndNavigate(
                context, AppRoute.responsibleBottomBar);
          }
          if (role == 'user') {
            MyAppRouter.clearAndNavigate(context, AppRoute.userBottomNavBar);
          }
          if (role == 'seller') {
            MyAppRouter.clearAndNavigate(context, AppRoute.sellerBottomBar);
          }
          showSnackbar(message: message);
        },
      );
    } catch (e) {
      log('Error during Firebase login: $e');
      showSnackbar(message: 'An error occurred. $e');
    } finally {
      context.loaderOverlay.hide();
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
