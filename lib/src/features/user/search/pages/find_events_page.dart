import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/app_images.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_app_bar.dart';
import 'package:flutter_application_copcup/src/core/api_end_points.dart';
import 'package:flutter_application_copcup/src/features/responsible/add_event/controller/event_controller.dart';
import 'package:flutter_application_copcup/src/features/user/search/widgets/section_header.dart';
import 'package:flutter_application_copcup/src/features/user/search_events/controller/search_event_controller.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:provider/provider.dart';

class FindEventsPage extends StatefulWidget {
  @override
  _FindEventsPageState createState() => _FindEventsPageState();
}

class _FindEventsPageState extends State<FindEventsPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<SearchEventController>(context, listen: false)
          .fetchNearbyEvents();
      Provider.of<SearchEventController>(context, listen: false)
          .fetchMostPopularEvents();
      Provider.of<SearchEventController>(context, listen: false)
          .gettheLatestOrder();
    });
  }

  final ValueNotifier<int> selectedKg = ValueNotifier<int>(1);
  final TextEditingController searchController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    final searchEventController = Provider.of<SearchEventController>(context);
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
                        // Padding(
                        //   padding: const EdgeInsets.all(8.0),
                        //   child: Text(
                        //     "Sort by:",
                        //     style: textTheme(context).bodySmall?.copyWith(
                        //           color: colorScheme(context)
                        //               .onSurface
                        //               .withOpacity(0.5),
                        //         ),
                        //   ),
                        // ),
                        ValueListenableBuilder<int>(
                          valueListenable: selectedKg,
                          builder: (context, value, _) {
                            return Row(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: DropdownButton<int>(
                                    value: value,
                                    icon: Icon(Icons.expand_more, size: 16),
                                    underline: SizedBox(),
                                    onChanged: (int? newValue) {
                                      if (newValue != null) {
                                        selectedKg.value = newValue;

                                        // Add filtering logic here based on selection
                                        if (newValue == 0) {
                                          // Show all events
                                          searchEventController
                                              .fetchNearbyEvents();
                                        } else {
                                          // Show nearest events
                                          searchEventController
                                              .fetchMostPopularEvents();
                                        }
                                      }
                                    },
                                    items: [
                                      DropdownMenuItem<int>(
                                        value: 0,
                                        child: Text(
                                          "All Events",
                                          style: textTheme(context)
                                              .bodySmall
                                              ?.copyWith(
                                                color: colorScheme(context)
                                                    .onSurface
                                                    .withOpacity(0.5),
                                              ),
                                        ),
                                      ),
                                      DropdownMenuItem<int>(
                                        value: 1,
                                        child: Text(
                                          "Nearest Events",
                                          style: textTheme(context)
                                              .bodySmall
                                              ?.copyWith(
                                                color: colorScheme(context)
                                                    .onSurface
                                                    .withOpacity(0.5),
                                              ),
                                        ),
                                      ),
                                    ],
                                  ),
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
              Consumer2<SearchEventController, EventController>(
                builder: (context, value, eventcontroller, child) {
                  return searchEventController.isLoading
                      ? const Center(child: CircularProgressIndicator())
                      : searchEventController.eventsResponse == null ||
                              searchEventController.eventsResponse.isEmpty
                          ? const Center(
                              child: Text("No Nearest Event Available"))
                          : SizedBox(
                              height: 230,
                              child: ListView.builder(
                                scrollDirection: Axis.horizontal,
                                itemCount:
                                    searchEventController.eventsResponse.length,
                                itemBuilder: (context, index) {
                                  final event = searchEventController
                                      .eventsResponse[index];
                                  final events =
                                      eventcontroller.eventList[index];
                                  return Padding(
                                    padding: const EdgeInsets.only(right: 10),
                                    child: GestureDetector(
                                      onTap: () async {
                                        // eventcontroller
                                        //     .selectEvent(event.eventName);
                                        // final result = await context.pushNamed(
                                        //   AppRoute.specificEventDetailPage,
                                        //   extra: event,
                                        // );
                                        // print(result);
                                        // if (result == true) {
                                        //   await eventcontroller.getEventList();
                                        // }
                                      },
                                      child: Container(
                                        width: 170,
                                        decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(15),
                                          color: Colors.white,
                                          boxShadow: [
                                            BoxShadow(
                                              color:
                                                  Colors.black.withOpacity(0.1),
                                              spreadRadius: 2,
                                              blurRadius: 5,
                                              offset: Offset(0, 3),
                                            ),
                                          ],
                                        ),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            ClipRRect(
                                              borderRadius: BorderRadius.only(
                                                topLeft: Radius.circular(15),
                                                topRight: Radius.circular(15),
                                              ),
                                              child: Image.network(
                                                '${event.image}',
                                                height: 137,
                                                width: 177,
                                                fit: BoxFit.cover,
                                              ),
                                            ),
                                            Padding(
                                              padding:
                                                  const EdgeInsets.all(8.0),
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    event.eventName,
                                                    style: textTheme(context)
                                                        .bodyLarge
                                                        ?.copyWith(
                                                          color: colorScheme(
                                                                  context)
                                                              .onSurface
                                                              .withOpacity(0.9),
                                                          fontWeight:
                                                              FontWeight.w600,
                                                        ),
                                                    maxLines: 1,
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                  ),
                                                  SizedBox(height: 4),
                                                  Text(
                                                    event.address,
                                                    style: textTheme(context)
                                                        .labelSmall
                                                        ?.copyWith(
                                                          fontSize: 10,
                                                          color: colorScheme(
                                                                  context)
                                                              .onSurface
                                                              .withOpacity(0.4),
                                                          fontWeight:
                                                              FontWeight.w400,
                                                        ),
                                                    maxLines: 1,
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                  ),
                                                ],
                                              ),
                                            ),
                                            Align(
                                              alignment: Alignment.bottomRight,
                                              child: Padding(
                                                padding: const EdgeInsets.only(
                                                    right: 8.0, bottom: 8.0),
                                                child: CircleAvatar(
                                                  radius: 12,
                                                  backgroundColor:
                                                      Theme.of(context)
                                                          .colorScheme
                                                          .primary,
                                                  child: Icon(
                                                    Icons.arrow_forward,
                                                    color: Colors.white,
                                                    size: 14,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  );
                                },
                              ),
                            );
                },
              ),
              SizedBox(height: 20),
              SectionHeader(
                title: AppLocalizations.of(context)!.mostPopularSectionTitle,
              ),
              SizedBox(height: 10),
              searchEventController.isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : searchEventController.popularEvents == null ||
                          searchEventController.popularEvents.isEmpty
                      ? const Center(child: Text("No Popular Events"))
                      : SizedBox(
                          height: 230,
                          child: ListView.builder(
                            scrollDirection: Axis.horizontal,
                            itemCount:
                                searchEventController.popularEvents.length,
                            itemBuilder: (context, index) {
                              final event =
                                  searchEventController.popularEvents[index];
                              return Padding(
                                padding: const EdgeInsets.only(right: 10),
                                child: Padding(
                                  padding: const EdgeInsets.all(2.0),
                                  child: Container(
                                    width: 170,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(15),
                                      color: Colors.white,
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.black.withOpacity(0.1),
                                          spreadRadius: 2,
                                          blurRadius: 5,
                                          offset: Offset(0, 3),
                                        ),
                                      ],
                                    ),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        ClipRRect(
                                          borderRadius: BorderRadius.only(
                                            topLeft: Radius.circular(15),
                                            topRight: Radius.circular(15),
                                          ),
                                          child: Image.network(
                                            event.imageUrl,
                                            height: 137,
                                            width: 177,
                                            fit: BoxFit.cover,
                                          ),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                event.eventName,
                                                style: textTheme(context)
                                                    .bodyLarge
                                                    ?.copyWith(
                                                      color:
                                                          colorScheme(context)
                                                              .onSurface
                                                              .withOpacity(0.9),
                                                      fontWeight:
                                                          FontWeight.w600,
                                                    ),
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
                                              ),
                                              SizedBox(height: 4),
                                              Text(
                                                event.address,
                                                style: textTheme(context)
                                                    .labelSmall
                                                    ?.copyWith(
                                                      fontSize: 10,
                                                      color:
                                                          colorScheme(context)
                                                              .onSurface
                                                              .withOpacity(0.4),
                                                      fontWeight:
                                                          FontWeight.w400,
                                                    ),
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
                                              ),
                                            ],
                                          ),
                                        ),
                                        Align(
                                          alignment: Alignment.bottomRight,
                                          child: Padding(
                                            padding: const EdgeInsets.only(
                                                right: 8.0, bottom: 8.0),
                                            child: CircleAvatar(
                                              radius: 12,
                                              backgroundColor: Theme.of(context)
                                                  .colorScheme
                                                  .primary,
                                              child: Icon(
                                                Icons.arrow_forward,
                                                color: Colors.white,
                                                size: 14,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
              SizedBox(height: 20),
              SectionHeader(
                title: AppLocalizations.of(context)!.lastOrdersSectionTitle,
              ),
              SizedBox(height: 10),
              searchEventController.isLatestOrderloading
                  ? const Center(child: CircularProgressIndicator())
                  : searchEventController.latestOrder == null ||
                          searchEventController.latestOrder!.orderItems.isEmpty
                      ? const Center(child: Text("No latest orders available"))
                      : SizedBox(
                          height: 230,
                          child: ListView.builder(
                            scrollDirection: Axis.horizontal,
                            itemCount: searchEventController
                                .latestOrder!.orderItems.length,
                            itemBuilder: (context, index) {
                              final latestOrderItem = searchEventController
                                  .latestOrder!.orderItems[index];
                              return Padding(
                                padding: const EdgeInsets.only(right: 10),
                                child: Padding(
                                  padding: const EdgeInsets.all(2.0),
                                  child: Container(
                                    width: 170,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(15),
                                      color: Colors.white,
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.black.withOpacity(0.1),
                                          spreadRadius: 2,
                                          blurRadius: 5,
                                          offset: Offset(0, 3),
                                        ),
                                      ],
                                    ),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        ClipRRect(
                                          borderRadius: BorderRadius.only(
                                            topLeft: Radius.circular(15),
                                            topRight: Radius.circular(15),
                                          ),
                                          child: Image.network(
                                            '${ApiEndpoints.baseImageUrl}${latestOrderItem.foodItem!.image!}',
                                            height: 137,
                                            width: 177,
                                            fit: BoxFit.cover,
                                          ),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                latestOrderItem.foodItem!.name!,
                                                style: textTheme(context)
                                                    .bodyLarge
                                                    ?.copyWith(
                                                      color:
                                                          colorScheme(context)
                                                              .onSurface
                                                              .withOpacity(0.9),
                                                      fontWeight:
                                                          FontWeight.w600,
                                                    ),
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
                                              ),
                                              SizedBox(height: 4),
                                              Text(
                                                latestOrderItem.foodItem!.price
                                                    .toString(),
                                                style: textTheme(context)
                                                    .labelSmall
                                                    ?.copyWith(
                                                      fontSize: 10,
                                                      color:
                                                          colorScheme(context)
                                                              .onSurface
                                                              .withOpacity(0.4),
                                                      fontWeight:
                                                          FontWeight.w400,
                                                    ),
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
                                              ),
                                            ],
                                          ),
                                        ),
                                        Align(
                                          alignment: Alignment.bottomRight,
                                          child: Padding(
                                            padding: const EdgeInsets.only(
                                                right: 8.0, bottom: 8.0),
                                            child: CircleAvatar(
                                              radius: 12,
                                              backgroundColor: Theme.of(context)
                                                  .colorScheme
                                                  .primary,
                                              child: Icon(
                                                Icons.arrow_forward,
                                                color: Colors.white,
                                                size: 14,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSearchBar(BuildContext context) {
    final searchEventController = Provider.of<SearchEventController>(context);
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
          GestureDetector(
            onTap: () {
              final query = searchController.text.trim();
              searchEventController.searchEvents(eventName: query);
            },
            child: Container(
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
          ),
        ],
      ),
    );
  }
}
