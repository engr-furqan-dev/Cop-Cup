import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/models/event_category_model.dart';

class CategoryProvider extends ChangeNotifier {
  EventCategoryModel? _selectedCategory;

  EventCategoryModel? get selectedCategory => _selectedCategory;

  void selectCategory(EventCategoryModel category) {
    _selectedCategory = category;
    notifyListeners();
  }
}
