import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/features/common_apis/model/event_model.dart';
import 'package:flutter_application_copcup/src/features/common_apis/repository/event_category_repository.dart';

class EventCategoryController with ChangeNotifier {
  EventCategoryRepository _eventCategoryRepository = EventCategoryRepository();

  List<EventCategoryModel> _eventCategoryList = [];
  List<EventCategoryModel> get eventCategoryList => _eventCategoryList;

  Future<void> getCategoryList() async {
    _eventCategoryList = await _eventCategoryRepository.getAllEventCategory();
    notifyListeners();
  }
}
