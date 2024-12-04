import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/features/responsible/add_seller/seller_auth_repository/seller_auth_repository.dart';
import 'package:flutter_application_copcup/src/models/user_professional_model.dart';

class SellerAuthController extends ChangeNotifier {
  final SellerAuthRepository sellerAuthRepository = SellerAuthRepository();
  bool _isSellerLoading = false;
  bool get isSelerLoading => _isSellerLoading;
  //! Get All Sellers
  List<UserProfessionalModel> _allSellerList = [];
  List<UserProfessionalModel> get allSellerList => _allSellerList;

  Future<void> getSellerList() async {
    _isSellerLoading = true;
    notifyListeners();
    _allSellerList = await sellerAuthRepository.getAllSeller();
    _isSellerLoading = false;
    notifyListeners();
    print(_allSellerList);
  }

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

  bool _isResponisbleLoading = false;
  bool get isResponisbleLoading => _isResponisbleLoading;
  //! Get All Sellers
  List<UserProfessionalModel> _allResponisbleList = [];
  List<UserProfessionalModel> get allResponisbleList => _allResponisbleList;

  Future<void> getResponsiblesList() async {
    _isResponisbleLoading = true;
    notifyListeners();
    _allResponisbleList = await sellerAuthRepository.getAllProfessionals();
    _isResponisbleLoading = false;
    notifyListeners();
    print(_allResponisbleList);
  }
}
