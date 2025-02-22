import 'package:flutter/material.dart';

class ResponsibleHomeProvider with ChangeNotifier {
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

  bool _resAllCategoryBool = false;
  bool get resAllCategoryBool => _resAllCategoryBool;

  bool _resCreateItem = false;
  bool get resCreateItem => _resCreateItem;

  bool _resFoodDetailBool = false;
  bool get resFoodDetailBool => _resFoodDetailBool;
  void updateResponsibleBool(val) {
    _resAllCategoryBool = val;
    _resFoodDetailBool = val;
    _resCreateItem = val;
    notifyListeners();
  }
}
