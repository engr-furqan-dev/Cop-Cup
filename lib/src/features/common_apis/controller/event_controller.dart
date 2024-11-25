import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/features/common_apis/model/event_model.dart';
import 'package:flutter_application_copcup/src/features/common_apis/repository/event_repository.dart';

class EventController with ChangeNotifier {
  final EventRepository _eventRepository = EventRepository();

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
}
