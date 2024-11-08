import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/features/seller/home/model/stock_model.dart';

class SellerHomeProvider with ChangeNotifier {
  bool _switchToggle = false;
  bool get switchToggle => _switchToggle;
  void updateSwitchStatus() {
    _switchToggle = !_switchToggle;
    notifyListeners();
  }

  int _categoryIndex = -1;
  int get categoryIndex => _categoryIndex;
  void selectedCategory(index) {
    _categoryIndex = index;
    notifyListeners();
  }

  //_____________________Btm BAr_________________________
  int _currentIndex = 0;

  int get currentIndex => _currentIndex;

  void setCurrentIndex(int index) {
    _currentIndex = index;
    notifyListeners();
  }
}
