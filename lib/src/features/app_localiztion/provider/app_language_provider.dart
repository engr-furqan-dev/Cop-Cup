import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppLanguageNotifier extends ChangeNotifier {
  Locale _locale = const Locale('en');

  Locale get locale => _locale;

  // AppLanguageNotifier() {
  //   _fetchLocale();
  // }

  // Future<void> _fetchLocale() async {
  //   var prefs = await SharedPreferences.getInstance();
  //   String? languageCode = prefs.getString('language_code');

  //   if (languageCode != null) {
  //     _locale = Locale(languageCode);
  //     notifyListeners();
  //   }
  // }

  Future<void> changeLanguage(Locale type) async {
    var prefs = await SharedPreferences.getInstance();

    if (_locale == type) {
      return;
    }

    if (type == const Locale("fr")) {
      _locale = const Locale("fr");
      await prefs.setString('language_code', 'fr');
    } else {
      _locale = const Locale("en");
      await prefs.setString('language_code', 'en');
    }
    notifyListeners();
  }
}
