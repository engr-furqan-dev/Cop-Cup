import 'package:flutter/material.dart';

class CountryPickerProvider extends ChangeNotifier {
  // Set the initial selected flag and country code to France 🇫🇷 and +33
  String _selectedFlag = '🇫🇷';
  String _selectedPrefix = '+33';

  String get selectedFlag => _selectedFlag;
  String get selectedPrefix => _selectedPrefix;

  // Method to update the selected country and flag
  void updateCountry(String flag, String prefix) {
    _selectedFlag = flag;
    _selectedPrefix = prefix;
    notifyListeners();
  }
}
