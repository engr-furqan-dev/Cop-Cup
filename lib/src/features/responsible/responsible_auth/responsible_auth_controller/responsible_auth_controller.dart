import 'dart:developer';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/features/responsible/responsible_auth/responsible_auth_repository/responsible_auth_repository.dart';
import 'package:flutter_application_copcup/src/models/user_professional_model.dart';

class ResponsibleAuthController extends ChangeNotifier {
  final ResponsibleRepository _repository = ResponsibleRepository();
  bool _isProfessionalLoading = false;
  bool get isProfessionalLoading => _isProfessionalLoading;
  UserProfessionalModel? _professional;
  bool _isLoading = false;
  String? _errorMessage;

  UserProfessionalModel? get professional => _professional;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  Future<void> registerresponsible({
    required File bannerImage,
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
        bannerImage,
        phonenumber,
        companyName,
        buinessType,
        kbisnumber,
        address,
      );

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

  Future<void> editResponsibleAccount({
    // required File bannerImage,
    required BuildContext context,
    required String companyName,
    required String buinessType,
    required String phonenumber,
    required String address,
    required String kbisnumber,
    required String email,
    required Function(String message) onSuccess,
    required Function(String error) onError,
  }) async {
    try {
      final bool isRegistered = await _repository.editResponsibleProfile(
          // bannerImage,
          phonenumber,
          companyName,
          buinessType,
          kbisnumber,
          address,
          email);

      if (isRegistered) {
        onSuccess('responsible account updated successful ');
      } else {
        onError('Updated failed ');
      }
    } catch (e) {
      log('Error in updating responsible: $e');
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

  Future<void> changeEmail({
    required String newEmail,
    required Function(String message) onSuccess,
    required Function(String error) onError,
    required BuildContext context,
  }) async {
    try {
      bool emailChange = await _repository.changeEmail(
        newEmail: newEmail,
      );

      if (emailChange) {
        onSuccess('chnage Email');
      } else {
        onError('Invalid email, Please try again.');
      }
    } catch (e) {
      onError('Error: ${e.toString()}');
    }
  }

  Future<void> changeEmailVerifyOtp({
    required String verificationCode,
    required Function(String message) onSuccess,
    required Function(String error) onError,
    required BuildContext context,
  }) async {
    try {
      bool emailChange = await _repository.changeEmailVerifyOtp(
        verificationCode: verificationCode,
      );

      if (emailChange) {
        onSuccess('Verify Otp And Changed Email');
      } else {
        onError('Invalid email, Please try again.');
      }
    } catch (e) {
      onError('Error: ${e.toString()}');
    }
  }

  Future<void> getProfessionalData() async {
    _isProfessionalLoading = true;
    notifyListeners();
    log('fetching professional');
    _professional = await _repository.getProfessionalDetail();
    if (_professional != null) {
      log('data fetched');
    }
    _isProfessionalLoading = false;
    notifyListeners();
    print(_professional);
  }
}
