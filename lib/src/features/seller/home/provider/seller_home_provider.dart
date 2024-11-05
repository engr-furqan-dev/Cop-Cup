import 'package:flutter/material.dart';

class SellerHomeProvider with ChangeNotifier {
  bool _switchToggle = false;
  bool get switchToggle => _switchToggle;
  void updateSwitchStatus() {
    _switchToggle = !_switchToggle;
    notifyListeners();
  }
}
