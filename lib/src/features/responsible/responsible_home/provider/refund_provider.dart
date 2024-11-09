import 'package:flutter/material.dart';

class RefundProvider with ChangeNotifier {
  final List<bool> _selectedItems = List.filled(10, false);
  final double _itemPrice = 25.0;

  List<bool> get selectedItems => _selectedItems;

  double get totalRefundAmount {
    double total = 0.0;
    for (var isSelected in _selectedItems) {
      if (isSelected) {
        total += _itemPrice;
      }
    }
    return total;
  }

  void toggleItemSelection(int index) {
    _selectedItems[index] = !_selectedItems[index];
    notifyListeners();
  }

  int get totalSelectedItems {
    return _selectedItems.where((isSelected) => isSelected).length;
  }
}
