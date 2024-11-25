import 'dart:developer';
import 'dart:io';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_application_copcup/src/common/constants/static_data.dart';
import 'package:flutter_application_copcup/src/common/utils/shared_preference_helper.dart';
import 'package:flutter_application_copcup/src/features/user/auth/sign_up/helper/otp_response_helper.dart';
import 'package:flutter_application_copcup/src/features/user/auth/repository/auth_repository.dart';
import 'package:flutter_application_copcup/src/models/user_model.dart';

import 'package:image_picker/image_picker.dart';

class AuthController extends ChangeNotifier {
  final AuthRepositary _repository = AuthRepositary();

  String? _fcmToken;
  List<UserProfile> _userProfiles = [];
  List<UserProfile> get userProfiles => _userProfiles;
  File? _image;
  File? get image => _image;
  UserProfile? _user;
  bool _isLoading = false;
  String? _errorMessage;

  UserProfile? get user => _user;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<void> pickImage() async {
    final ImagePicker picker = ImagePicker();
    final XFile? selectedImage =
        await picker.pickImage(source: ImageSource.gallery);

    if (selectedImage != null) {
      _image = File(selectedImage.path);
      notifyListeners();
    }
  }

  Future<void> sendotp({
    required UserProfile user,
    required String password,
    required Function(String message) onSuccess,
    required Function(String error) onError,
    required BuildContext context,
  }) async {
    try {
      OtpResponse isOtpSent = await _repository.sendOtp(
        password: '2423243',
        user: user,
      );
      if (isOtpSent.success) {
        onSuccess('OTP sent successfully to ${user.email}');
      } else {
        onError('${isOtpSent.mesage}');
      }
    } catch (e) {
      onError(e.toString());
    } finally {
      notifyListeners();
    }
  }

  Future<void> verifyOtp(
      {required UserProfile user,
      required String email,
      required String password,
      required Function(String message) onSuccess,
      required Function(String error) onError,
      required BuildContext context,
      required String otpCode}) async {
    try {
      bool isOtpVerified = await _repository.verifyOtp(
          userprofile: user, password: '12345678', otpCode: otpCode);
      if (isOtpVerified) {
        onSuccess('OTP has been verified');
        StaticData.isLoggedIn;
        SharedPrefHelper.saveBool(isLoggedInText, true);
      } else {
        onError('Invalid OTP, Please try again.');
      }
    } catch (e) {
      onError(e.toString());
    } finally {
      notifyListeners();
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

  Future<void> registerUser(
      {required String email,
      required String password,
      required Function(String message) onSuccess,
      required Function(String error) onError,
      required BuildContext context,
      required num otpCode}) async {
    try {
      _isLoading = true;
      notifyListeners();
      await getFCMToken();
      bool isRegister = await _repository.registerUser(
          email,
          otpCode,
          password,
          _fcmToken ??
              "cSkTRshzS9Gxz2ngVVHir6:APA91bGKFIjKgOOv--P3semoiC-miX1ugmI125sd70oo_iHobBNUP3J-u0FaJMvpttLYOaUFjrWkGjKOapkOoFTtW6dHusiRozoClmTgjMmnP_8IgPsmFR8");
      if (isRegister) {
        onSuccess('Account Created Successfully');
      } else {
        onError('Error while account creation, Please try again.');
      }
    } catch (e) {
      onError(e.toString());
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
}
