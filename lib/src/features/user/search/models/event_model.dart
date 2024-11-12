import 'event.dart';

class EventsModel {
  final List<Event> aroundMeEvents;
  final List<Event> popularEvents;
  final List<Event> lastOrders;

  EventsModel({
    required this.aroundMeEvents,
    required this.popularEvents,
    required this.lastOrders,
  });

  List<Event> get allEvents => aroundMeEvents + popularEvents + lastOrders;

  List<Event> filterEvents(String query) {
    if (query.isEmpty) return allEvents;

    final lowerCaseQuery = query.toLowerCase();
    return allEvents.where((event) {
      return event.title.toLowerCase().contains(lowerCaseQuery) ||
          event.location.toLowerCase().contains(lowerCaseQuery);
    }).toList();
  }
}
