import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/models/event_model.dart';
import 'package:flutter_application_copcup/src/features/responsible/add_event/repository/event_repository.dart';

class EventController with ChangeNotifier {
  final EventRepository _eventRepository = EventRepository();
  String? selectedCategory;
  int? selectedCategoryId;
  String? selectedDay;

  final List<String> daysOfWeek = [
    'Mon',
    'Tue',
    'Wed',
    'Thu',
    'Fri',
    'Sat',
    'Sun'
  ];

  void updateCategory(String categoryName, int categoryId) {
    selectedCategory = categoryName;
    selectedCategoryId = categoryId;
    notifyListeners();
  }

  void updateDay(String day) {
    selectedDay = day;
    notifyListeners();
  }

  bool _isEventLoading = false;
  bool get isEventLoading => _isEventLoading;

  List<EventModel> _eventList = [];
  List<EventModel> get eventList => _eventList;

  Future<void> getEventList() async {
    _isEventLoading = true;
    _eventList = await _eventRepository.getAllEvents();
    _isEventLoading = false;
    notifyListeners();
    print(_eventList);
  }

  //! Add Event

  // Add a new event
  Future<bool> createEvent({
    required String event_name,
    required File image,
    required String address,
    required List<String> days,
    required String description,
    required int event_category_id,
  }) async {
    try {
      final bool isAdded = await _eventRepository.addEvent(
        event_name: event_name,
        image: image,
        address: address,
        days: days,
        description: description,
        event_category_id: event_category_id,
      );

      return isAdded;
    } catch (e) {
      print('Error in createEvent: $e');
      return false;
    }
  }

  //! Update Event
  Future<bool> updateEvent({
    required String event_name,
    required File image,
    required String address,
    required List<String> days,
    required String description,
    required int event_category_id,
    required String id,
  }) async {
    try {
      final isUpdated = await _eventRepository.updateEvent(
        event_name: event_name,
        image: image,
        address: address,
        days: days,
        description: description,
        event_category_id: event_category_id,
        id: id,
      );
      return isUpdated;
    } catch (e) {
      print('Error in updateEvent: $e');
      return false;
    }
  }
  //! Delete Event

  Future<bool> deleteEvent({required String id}) async {
    try {
      final isDeleted = await _eventRepository.deleteEvent(id: id);
      return isDeleted;
    } catch (e) {
      print('Error in deleteEvent: $e');
      return false;
    }
  }
}
