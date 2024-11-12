import 'package:flutter/material.dart';

class RefundProvider with ChangeNotifier {
  int? selectedItemIndex;

  void toggleItemSelection(int index) {
    if (selectedItemIndex == index) {
      selectedItemIndex = null;
    } else {
      selectedItemIndex = index;
    }
    notifyListeners();
  }
}
