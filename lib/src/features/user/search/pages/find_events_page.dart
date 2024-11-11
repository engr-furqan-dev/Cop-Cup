import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/app_images.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_app_bar.dart';
import 'package:flutter_application_copcup/src/features/user/home/model/event_model.dart';
import 'package:flutter_application_copcup/src/features/user/search/widgets/search_event_card.dart';
import 'package:flutter_application_copcup/src/features/user/search/widgets/section_header.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

class FindEventsPage extends StatefulWidget {
  @override
  _FindEventsPageState createState() => _FindEventsPageState();
}

class _FindEventsPageState extends State<FindEventsPage> {
  final TextEditingController searchController = TextEditingController();
  List<Event> allEvents = [];
  List<Event> filteredEvents = [];
  final List<Event> aroundMeEvents = [
    Event(
        title: 'Music Concert',
        location: '1234 Market street',
        imageurl:
            'https://images.pexels.com/photos/2263436/pexels-photo-2263436.jpeg?cs=srgb&dl=pexels-teddy-2263436.jpg&fm=jpg'),
    Event(
        title: 'Art Exhibition',
        location: 'US 1234 Market street',
        imageurl:
            'https://2.imimg.com/data2/ER/MF/MY-3995939/art-exhibit-500x500.jpg'),
  ];
  final List<Event> popularEvents = [
    Event(
        title: 'Music Concert',
        location: '1234 Market street,san Francisco',
        imageurl:
            'https://images.pexels.com/photos/2263436/pexels-photo-2263436.jpeg?cs=srgb&dl=pexels-teddy-2263436.jpg&fm=jpg'),
    Event(
        title: 'Art Exhibition',
        location: 'US 1234 Market street,san Francisco,',
        imageurl:
            'https://2.imimg.com/data2/ER/MF/MY-3995939/art-exhibit-500x500.jpg'),
  ];

  final List<Event> lastOrders = [
    Event(
        title: 'Music Concert',
        location: '1234 Market street,san Francisco',
        imageurl:
            'https://images.pexels.com/photos/2263436/pexels-photo-2263436.jpeg?cs=srgb&dl=pexels-teddy-2263436.jpg&fm=jpg'),
    Event(
        title: 'Art Exhibition',
        location: 'US 1234 Market street,san Francisco,',
        imageurl:
            'https://2.imimg.com/data2/ER/MF/MY-3995939/art-exhibit-500x500.jpg'),
  ];

  @override
  void initState() {
    super.initState();
    allEvents = aroundMeEvents + popularEvents + lastOrders;
    filteredEvents = allEvents;
    searchController.addListener(_filterEvents);
  }

  @override
  void dispose() {
    searchController.removeListener(_filterEvents);
    searchController.dispose();
    super.dispose();
  }

  void _filterEvents() {
    final query = searchController.text.toLowerCase();
    setState(() {
      filteredEvents = allEvents
          .where((event) =>
              event.title.toLowerCase().contains(query) ||
              event.location.toLowerCase().contains(query))
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: "Find Events",
        onLeadingPressed: () {
          context.pop();
        },
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                decoration: BoxDecoration(
                  color: colorScheme(context).surface,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.3),
                      spreadRadius: 2,
                      blurRadius: 5,
                      offset: Offset(0, 3),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    SvgPicture.asset(
                      AppIcons.searchBLackIcon,
                      height: 15,
                      width: 15,
                      color: colorScheme(context).onSurface,
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      child: TextField(
                        controller: searchController,
                        decoration: InputDecoration(
                          hintText: 'Search for...',
                          hintStyle: textTheme(context).titleSmall?.copyWith(
                              color: colorScheme(context)
                                  .onSurface
                                  .withOpacity(0.3),
                              fontWeight: FontWeight.w700),
                          border: InputBorder.none,
                        ),
                      ),
                    ),
                    Container(
                      height: 40,
                      width: 45,
                      decoration: BoxDecoration(
                        color: colorScheme(context).primary,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Center(
                        child: SvgPicture.asset(
                          AppIcons.filterIcon,
                          height: 20,
                          width: 20,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20),
              SectionHeader(title: "Around Me", sortOptions: true),
              SizedBox(height: 10),
              buildEventList(filteredEvents, context),
              SizedBox(height: 20),
              SectionHeader(title: "Most popular", sortOptions: true),
              SizedBox(height: 10),
              buildEventList(filteredEvents, context),
              SizedBox(height: 20),
              SectionHeader(title: "Last Orders", sortOptions: true),
              SizedBox(height: 10),
              buildEventList(filteredEvents, context),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildEventList(List<Event> events, BuildContext context) {
    if (events.isEmpty) {
      return Center(
        child: Text(
          'No events found.',
          style: textTheme(context).bodyLarge?.copyWith(
                color: colorScheme(context).onSurface.withOpacity(0.6),
              ),
        ),
      );
    }
    return SizedBox(
      height: 230,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: events.length,
        itemBuilder: (context, index) {
          final event = events[index];
          return Padding(
            padding: const EdgeInsets.only(right: 10),
            child: SearchEventCard(event: event),
          );
        },
      ),
    );
  }
}
