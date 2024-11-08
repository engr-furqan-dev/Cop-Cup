import 'package:flutter/material.dart';

class SellerOrderProvider with ChangeNotifier {
  int _orderIndexs = 0;
  int get orderIndexs => _orderIndexs;
  void changeOrderIndexs(index) {
    _orderIndexs = index;
    notifyListeners();
  }
}
