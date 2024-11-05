import 'package:flutter/material.dart';

class CountryPickerProvider extends ChangeNotifier {
  String _selectedFlag = '🇺🇸';
  String _selectedPrefix = '+1';

  String get selectedFlag => _selectedFlag;
  String get selectedPrefix => _selectedPrefix;

  void updateCountry(String flag, String prefix) {
    _selectedFlag = flag;
    _selectedPrefix = prefix;
    notifyListeners();
  }
}
