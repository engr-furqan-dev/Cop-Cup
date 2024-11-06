import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/app_images.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_app_bar.dart';
import 'package:flutter_application_copcup/src/features/user/home/model/event_model.dart';
import 'package:flutter_application_copcup/src/features/user/search/widgets/search_event_card.dart';
import 'package:flutter_application_copcup/src/features/user/search/widgets/section_header.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

class FindEventsPage extends StatelessWidget {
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
  Widget build(BuildContext context) {
    final search = TextEditingController();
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
                        controller: search,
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
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            SvgPicture.asset(
                              AppIcons.filterIcon,
                              height: 20,
                              width: 20,
                            ),
                          ],
                        )),
                  ],
                ),
              ),
              SizedBox(height: 20),
              SectionHeader(title: "Around me", sortOptions: true),
              SizedBox(height: 10),
              buildEventList(aroundMeEvents, context),
              SizedBox(height: 20),
              SectionHeader(title: "Most popular"),
              SizedBox(height: 10),
              buildEventList(popularEvents, context),
              SizedBox(height: 20),
              SectionHeader(title: "Last Orders"),
              SizedBox(height: 10),
              buildEventList(lastOrders, context),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildEventList(List<Event> aroundMeEvents, BuildContext context) {
    return SizedBox(
      height: 230,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: aroundMeEvents.length,
        itemBuilder: (context, index) {
          final event = aroundMeEvents[index];
          return Padding(
            padding: const EdgeInsets.only(right: 10),
            child: SearchEventCard(event: event),
          );
        },
      ),
    );
  }
}
