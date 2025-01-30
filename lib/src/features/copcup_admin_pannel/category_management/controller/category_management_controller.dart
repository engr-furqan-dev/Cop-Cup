import 'package:flutter/material.dart';

class CategoryManagementController with ChangeNotifier {
  int _pageIndex = 0;
  int get pageIndex => _pageIndex;
  void updatePageIndex(index) {
    _pageIndex = index;

    notifyListeners();
  }
}
