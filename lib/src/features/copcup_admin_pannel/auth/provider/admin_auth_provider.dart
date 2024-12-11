import 'package:flutter/material.dart';

class AdminAuthController with ChangeNotifier {
  bool _hideToggle = true;
  bool get hideToggle => _hideToggle;
  void hideToggleUpdate() {
    _hideToggle = !_hideToggle;
    notifyListeners();
  }

  List<bool> _checkBoxIndex = List.generate(2, (index) => true);
  List<bool> get checkBoxIndex => _checkBoxIndex;
  void checkBoxIndexUpdate(index) {
    _checkBoxIndex[index] = !_checkBoxIndex[index];

    notifyListeners();
  }
}
