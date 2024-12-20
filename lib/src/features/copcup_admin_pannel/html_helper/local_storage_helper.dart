import 'package:universal_html/html.dart';

class LocalStorageHelper {
  static Storage localStorage = window.localStorage;

  ///Save data in local storage
  static void storeValue(String key, String value) {
    localStorage[key] = value;
  }

  /// get a data
  static String? getValue(String key) {
    return localStorage[key];
  }

// remove data
  static void removeValue(String key) {
    localStorage.remove(key);
  }

//clear all
  static void clearAll() {
    localStorage.clear();
  }
}
