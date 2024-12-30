import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/utils/custom_snack_bar.dart';
import 'package:flutter_application_copcup/src/models/event_model.dart';
import 'package:flutter_application_copcup/src/features/responsible/add_event/repository/event_repository.dart';
import 'package:flutter_application_copcup/src/models/specific_event_details.dart';
import 'package:go_router/go_router.dart';
import 'package:loader_overlay/loader_overlay.dart';

class EventController with ChangeNotifier {
  final EventRepository _eventRepository = EventRepository();

  //! Selected Event
  String? _selectedEvent;
  String? get selectedEvent => _selectedEvent;

  void selectEvent(String event) {
    _selectedEvent = event;
    notifyListeners();
  }

  bool _isEventLoading = false;
  bool get isEventLoading => _isEventLoading;

  List<EventModel> _eventList = [];
  List<EventModel> get eventList => _eventList;

  // List<EventModel> _filteredEvents = [];
  // List<EventModel> get filteredEvents => _filteredEvents;
  // // Future<void> fetchAndFilterEvents(int categoryId) async {
  // //   _eventList = await _eventRepository.getAllEvents();
  // //   print("All Events: $_eventList");

  // //   await Future.delayed(Duration(seconds: 4));

  // //   _filteredEvents = _eventList
  // //       .where((event) =>
  // //           event.eventCategoryId != null &&
  // //           event.eventCategoryId == categoryId)
  // //       .toList();

  // //   notifyListeners();
  // // }

  Future<void> getEventList() async {
    _isEventLoading = true;
    notifyListeners();
    _eventList = await _eventRepository.getAllEvents();
    _isEventLoading = false;
    notifyListeners();
    print(_eventList);
  }

  bool _isEventLoadings = false;
  bool get isEventLoadings => _isEventLoadings;

  bool _isFoodCategoriesLoading = false;
  bool get isFoodCategoriesLoading => _isFoodCategoriesLoading;

  EventResponse? _eventDetails;
  EventResponse? get eventDetails => _eventDetails;

  Future<void> getEventAndFoodCategories(int id) async {
    _isEventLoading = true;
    notifyListeners();

    try {
      _eventDetails = await _eventRepository.getEventDetails(id);
      print('event details ----------$_eventDetails');
      notifyListeners();

      // _foodCategories = await _eventRepository.getFoodCategories(id);
    } catch (e) {
      print("Error fetching event or food categories: $e");
      _eventDetails = null;
      // _foodCategories = [];
    } finally {
      _isEventLoading = false;
      notifyListeners();
    }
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
  Future<void> updateEvent({
    required BuildContext context,
    required String event_name,
    required File image,
    required String address,
    required List<String> days,
    required String description,
    required int event_category_id,
    required int id,
  }) async {
    context.loaderOverlay.show();

    final isUpdated = await _eventRepository
        .updateEvent(
          event_name: event_name,
          image: image,
          address: address,
          days: days,
          description: description,
          event_category_id: event_category_id,
          id: id,
        )
        .whenComplete(getEventList);
    context.loaderOverlay.hide();
    if (isUpdated) {
      showSnackbar(message: "Event updated successfully");
      notifyListeners();
      context.pop(true);
    } else {
      showSnackbar(message: "Something went wrong", isError: true);
    }
  }
  //! Delete Event

  Future<void> deleteEvent(
      {required String id, required BuildContext context}) async {
    final bool isDeleted = await _eventRepository.deleteEvent(id: id);
    if (isDeleted) {
      context.loaderOverlay.hide();
      showSnackbar(message: "event deleted successfully");
      notifyListeners();
      context.pop(true);
    } else {
      context.loaderOverlay.hide();
      showSnackbar(message: "somthing went wrong", isError: true);
    }
  }
}
