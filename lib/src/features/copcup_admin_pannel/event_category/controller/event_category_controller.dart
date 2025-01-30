import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/event_category/model/event_category_model.dart';

class SelectEventCategoryController with ChangeNotifier {
  List<bool> _selectCategoryIndex =
      List.generate(eventCategoryList.length, (index) {
    return false;
  });
  List<bool> get selectCategoryIndex => _selectCategoryIndex;
  void updateCategoryIndex(index) {
    _selectCategoryIndex[index] = !_selectCategoryIndex[index];
    notifyListeners();
  }
}
