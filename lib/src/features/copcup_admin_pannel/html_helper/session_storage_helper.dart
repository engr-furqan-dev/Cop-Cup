import 'package:universal_html/html.dart';

class SessionStorageHelper {
  static Storage sessionStorage = window.sessionStorage;

  ///Save data in local storage
  static void storeValue(String key, String value) {
    sessionStorage[key] = value;
  }

  /// get a data
  static String? getValue(String key) {
    return sessionStorage[key];
  }

  // remove data
  static void removeValue(String key) {
    sessionStorage.remove(key);
  }

  //clear all
  static void clearAll() {
    sessionStorage.clear();
  }
}
