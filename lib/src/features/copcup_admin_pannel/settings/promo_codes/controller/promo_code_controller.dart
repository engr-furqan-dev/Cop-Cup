import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/settings/promo_codes/model/promo_code_model.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/settings/promo_codes/repository/promo_code_repository.dart';

class PromoCodeController extends ChangeNotifier {
  final PromoCodeRepository _promocodeRepository = PromoCodeRepository();
  //! Create Promo Code

  Future<bool> createPromoCodes({
    required String code_name,
    required String max_limit,
    required String category,
    required String expiry,
  }) async {
    try {
      final bool isAdded = await _promocodeRepository.createPromoCode(
        code_name: code_name,
        max_limit: max_limit,
        category: category,
        expiry: expiry,
      );

      return isAdded;
    } catch (e) {
      print('Error in createEvent: $e');
      return false;
    }
  }

  //! Selected Event
  String? _selectedPromoCode;
  String? get selectedPromoCode => _selectedPromoCode;

  void selectPromoCodes(String promoCodes) {
    _selectedPromoCode = promoCodes;
    notifyListeners();
  }

  bool _isPromoCodesLoading = false;
  bool get isPromoCodesLoading => _isPromoCodesLoading;

  List<PromoCodeModel> _promoCodeList = [];
  List<PromoCodeModel> get promoCodeList => _promoCodeList;

  Future<void> getpromoCodes() async {
    _isPromoCodesLoading = true;
    notifyListeners();
    _promoCodeList = await _promocodeRepository.getAllPromoCodes();
    _isPromoCodesLoading = false;
    notifyListeners();
    print(_promoCodeList);
  }
}
