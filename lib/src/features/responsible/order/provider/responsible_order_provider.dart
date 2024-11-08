import 'package:flutter/material.dart';

class ResponsibleOrderProvider with ChangeNotifier {
  int _orderIndex = 0;
  int get orderIndex => _orderIndex;
  void changeOrderIndexs(index) {
    _orderIndex = index;
    notifyListeners();
  }
}
