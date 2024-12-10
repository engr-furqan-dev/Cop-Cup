import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/app_images.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_app_bar.dart';
import 'package:flutter_application_copcup/src/features/user/search/models/event_model.dart';

import 'package:flutter_application_copcup/src/features/user/search/widgets/search_event_card.dart';
import 'package:flutter_application_copcup/src/features/user/search/widgets/section_header.dart';
import 'package:flutter_svg/svg.dart';

import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import '../models/event.dart';

class FindEventsPage extends StatefulWidget {
  @override
  _FindEventsPageState createState() => _FindEventsPageState();
}

class _FindEventsPageState extends State<FindEventsPage> {
  final TextEditingController searchController = TextEditingController();
  late EventsModel eventsModel;
  final ValueNotifier<List<Event>> filteredAroundMe =
      ValueNotifier<List<Event>>([]);
  final ValueNotifier<List<Event>> filteredPopular =
      ValueNotifier<List<Event>>([]);
  final ValueNotifier<List<Event>> filteredLastOrders =
      ValueNotifier<List<Event>>([]);

  @override
  void initState() {
    super.initState();
    eventsModel = EventsModel(
      aroundMeEvents: [
        Event(
          title: 'Music Concert',
          location: '1234 Market Street',
          imageurl:
              'https://images.pexels.com/photos/2263436/pexels-photo-2263436.jpeg?cs=srgb&dl=pexels-teddy-2263436.jpg&fm=jpg',
        ),
        Event(
          title: 'Art Exhibition',
          location: 'US 1234 Market Street',
          imageurl:
              'https://2.imimg.com/data2/ER/MF/MY-3995939/art-exhibit-500x500.jpg',
        ),
      ],
      popularEvents: [
        Event(
          title: 'Taste of City',
          location: '1234 Market Street, San Francisco',
          imageurl:
              'https://s3-media0.fl.yelpcdn.com/bphoto/sXOauFmJ7iEpJTFliZu2Aw/348s.jpg',
        ),
        Event(
          title: 'City Marathon',
          location: 'US 1234 Market Street, San Francisco',
          imageurl:
              'https://marathontours.com/wp-content/uploads/2023/03/UANYCH-Photo-4-scaled.jpg',
        ),
      ],
      lastOrders: [
        Event(
          title: 'Concert',
          location: '1234 Market Street, San Francisco',
          imageurl:
              'https://www.visitphilly.com/wp-content/uploads/2024/03/the-mann-center-concert-photo-by-snicole-for-the-mann-2200x1237px.jpg',
        ),
        Event(
          title: 'Picnic Area',
          location: 'US 1234 Market Street, San Francisco',
          imageurl:
              'https://tourld.com/wp-content/uploads/2023/01/ezgif.com-gif-maker-2023-01-07T121212.274-1024x576.webp',
        ),
      ],
    );

    filteredAroundMe.value = eventsModel.aroundMeEvents;
    filteredPopular.value = eventsModel.popularEvents;
    filteredLastOrders.value = eventsModel.lastOrders;

    searchController.addListener(_filterEvents);
  }

  @override
  void dispose() {
    searchController.removeListener(_filterEvents);
    searchController.dispose();
    filteredAroundMe.dispose();
    filteredPopular.dispose();
    filteredLastOrders.dispose();
    super.dispose();
  }

  void _filterEvents() {
    final query = searchController.text.toLowerCase();

    if (query.isEmpty) {
      filteredAroundMe.value = eventsModel.aroundMeEvents;
      filteredPopular.value = eventsModel.popularEvents;
      filteredLastOrders.value = eventsModel.lastOrders;
    } else {
      filteredAroundMe.value = eventsModel.aroundMeEvents
          .where((event) =>
              event.title.toLowerCase().contains(query) ||
              event.location.toLowerCase().contains(query))
          .toList();

      filteredPopular.value = eventsModel.popularEvents
          .where((event) =>
              event.title.toLowerCase().contains(query) ||
              event.location.toLowerCase().contains(query))
          .toList();

      filteredLastOrders.value = eventsModel.lastOrders
          .where((event) =>
              event.title.toLowerCase().contains(query) ||
              event.location.toLowerCase().contains(query))
          .toList();
    }
  }

  final ValueNotifier<int> selectedKg = ValueNotifier<int>(1);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: AppLocalizations.of(context)!.findEventsTitle,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              _buildSearchBar(context),
              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SectionHeader(
                    title: AppLocalizations.of(context)!.aroundMeSectionTitle,
                  ),
                  Container(
                    height: 37,
                    width: 115,
                    decoration: BoxDecoration(
                      color: colorScheme(context).surface,
                      borderRadius: BorderRadius.circular(19),
                      border: Border.all(
                        color: Theme.of(context)
                            .colorScheme
                            .onSurface
                            .withOpacity(0.3),
                      ),
                    ),
                    child: Row(
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text(
                            "Sort by:",
                            style: textTheme(context).bodySmall?.copyWith(
                                  color: colorScheme(context)
                                      .onSurface
                                      .withOpacity(0.5),
                                ),
                          ),
                        ),
                        ValueListenableBuilder<int>(
                          valueListenable: selectedKg,
                          builder: (context, value, _) {
                            return Row(
                              children: [
                                DropdownButton<int>(
                                  value: value,
                                  icon: Icon(Icons.expand_more, size: 16),
                                  underline: SizedBox(),
                                  onChanged: (int? newValue) {
                                    if (newValue != null) {
                                      selectedKg.value = newValue;
                                    }
                                  },
                                  items: List.generate(5, (index) => index + 1)
                                      .map<DropdownMenuItem<int>>((int value) {
                                    return DropdownMenuItem<int>(
                                      value: value,
                                      child: Text(
                                        "$value km",
                                        style: textTheme(context)
                                            .bodySmall
                                            ?.copyWith(
                                              color: colorScheme(context)
                                                  .onSurface
                                                  .withOpacity(0.5),
                                            ),
                                      ),
                                    );
                                  }).toList(),
                                ),
                              ],
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10),
              ValueListenableBuilder<List<Event>>(
                valueListenable: filteredAroundMe,
                builder: (context, events, _) {
                  return buildEventList(events, context);
                },
              ),
              SizedBox(height: 20),
              SectionHeader(
                title: AppLocalizations.of(context)!.mostPopularSectionTitle,
              ),
              SizedBox(height: 10),
              buildEventList(eventsModel.popularEvents, context),
              SizedBox(height: 20),
              SectionHeader(
                title: AppLocalizations.of(context)!.lastOrdersSectionTitle,
              ),
              SizedBox(height: 10),
              ValueListenableBuilder<List<Event>>(
                valueListenable: filteredLastOrders,
                builder: (context, events, _) {
                  return buildEventList(events, context);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSearchBar(BuildContext context) {
    return Container(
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
                hintText: AppLocalizations.of(context)!.searchBarHint,
                hintStyle: textTheme(context).titleSmall?.copyWith(
                      color: colorScheme(context).onSurface.withOpacity(0.3),
                      fontWeight: FontWeight.w700,
                    ),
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
    );
  }

  Widget buildEventList(List<Event> events, BuildContext context) {
    if (events.isEmpty) {
      return Center(
        child: Text(
          AppLocalizations.of(context)!.noEventsFoundMessage,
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
