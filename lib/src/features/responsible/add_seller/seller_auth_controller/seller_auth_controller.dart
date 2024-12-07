import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/static_data.dart';
import 'package:flutter_application_copcup/src/common/utils/custom_snack_bar.dart';
import 'package:flutter_application_copcup/src/core/api_end_points.dart';

import 'package:flutter_application_copcup/src/core/api_helper.dart';
import 'package:flutter_application_copcup/src/features/responsible/add_seller/seller_auth_repository/seller_auth_repository.dart';
import 'package:flutter_application_copcup/src/models/user_professional_model.dart';
import 'package:loader_overlay/loader_overlay.dart';

class SellerAuthController extends ChangeNotifier {
  final ApiHelper _apiHelper = ApiHelper();
  final SellerAuthRepository sellerAuthRepository = SellerAuthRepository();
  bool _isSellerLoading = false;
  bool get isSelerLoading => _isSellerLoading;
  //! Get All Sellers
  List<UserProfessionalModel> _allSellerList = [];
  List<UserProfessionalModel> get allSellerList => _allSellerList;

  Future<void> getSellerList() async {
    _isSellerLoading = true;
    notifyListeners();
    try {
      _allSellerList = await sellerAuthRepository.getAllSeller();
    } catch (error) {
      print("Error fetching sellers: $error");
      _allSellerList = [];
    } finally {
      _isSellerLoading = false;
      notifyListeners();
    }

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
  //! Get All Responsible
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

  UserProfessionalModel? _user;
  bool _isLoading = false;
  String? _errorMessage;

  UserProfessionalModel? get user => _user;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  bool _isUserLoading = false;
  bool get isUserLoading => _isUserLoading;

  //! Get All Users

  Future<void> getSellerData() async {
    _isUserLoading = true;
    notifyListeners();
    log('fetching seller');
    _user = await getSeller();
    if (_user != null) {
      log('data fetched');
    }
    _isUserLoading = false;
    notifyListeners();
    print(user);
  }

  Future<void> updateSellerProfileControllerData({
    required BuildContext context,
    required File image,
    required String name,
    required String email,
    required String password,
    required int eventid,
    required int id,
    required Function(String message) onSuccess,
    required Function(String error) onError,
  }) async {
    context.loaderOverlay.show();

    final bool result = await sellerAuthRepository
        .updateSellerProfileRepoData(
          name: name,
          profileImage: image,
          id: id,
          email: email,
          password: password,
          eventid: eventid,
        )
        .whenComplete(getSellerData);
    context.loaderOverlay.hide();
    if (result) {
      onSuccess('updated seller profile successful for $email');
    } else {
      onError('updated seller profile failed for $email');
    }
  }

  Future<UserProfessionalModel?> getSeller() async {
    try {
      final token = StaticData.accessToken;
      if (token == null || token.isEmpty) {
        throw Exception('Authorization token is missing or expired');
      }

      final response = await _apiHelper.getRequest(
        endpoint: ApiEndpoints.getUser + '/${StaticData.userId}',
        authToken: token,
      );

      if (response.statusCode == 200) {
        Map<String, dynamic> responseBody = jsonDecode(response.body);

        log('Raw Response: $responseBody');

        if (responseBody.containsKey('user')) {
          final userData = responseBody['user'];

          List<Role> roles = (userData['roles'] as List<dynamic>?)
                  ?.map((json) => Role.fromJson(json))
                  .toList() ??
              [];

          final user = UserProfessionalModel.fromJson(userData);

          return user;
        } else {
          log('No user data found in the response');
          return null;
        }
      } else {
        log('Failed to get seller: ${response.statusCode}');
        return null;
      }
    } catch (e) {
      log('Error fetching user data: $e');
      return null;
    }
  }
}
