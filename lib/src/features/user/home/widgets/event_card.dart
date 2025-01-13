import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_application_copcup/src/features/responsible/add_event/controller/event_controller.dart';
import 'package:flutter_application_copcup/src/features/user/home/controller/favourite_controller.dart';
import 'package:flutter_application_copcup/src/models/event_model.dart';
import 'package:flutter_application_copcup/src/routes/go_router.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class EventCard extends StatelessWidget {
  final EventModel event;

  const EventCard({Key? key, required this.event}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final EventController eventController = EventController();
    return Consumer<FavouriteController>(
      builder: (context, favoritesController, child) {
        final isFavorite = favoritesController.favoriteEvents
            .any((favEvent) => favEvent.id == event.id);
        log(isFavorite.toString());
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
          child: Stack(
            children: [
              GestureDetector(
                onTap: () async {
                  eventController.selectEvent(event.eventName);
                  final result = await context.pushNamed(
                    AppRoute.specificEventDetailPage,
                    extra: event.id,
                  );
                  print(result);
                  if (result == true) {
                    await eventController.getEventList();
                  }
                },
                child: Container(
                  height: 200,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    image: DecorationImage(
                      image: NetworkImage("${event.image}"),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
              Positioned(
                top: 10,
                right: 10,
                child: CircleAvatar(
                  radius: 25,
                  backgroundColor:
                      colorScheme(context).surface.withOpacity(0.2),
                  child: IconButton(
                    onPressed: () async {
                      // if (favoritesController.isFavoritesLoading) return;

                      // Toggle favorite status
                      if (isFavorite) {
                        await favoritesController.removeFavorite(
                          context: context,
                          id: event.id.toString(),
                        );
                      } else {
                        await favoritesController.addFavorite(
                          context: context,
                          event: event,
                        );
                      }
                    },
                    icon: Icon(
                      isFavorite ? Icons.favorite : Icons.favorite_outline,
                      size: 23,
                      color: isFavorite ? Colors.red : Colors.grey,
                    ),
                  ),
                ),
              ),
              Positioned(
                bottom: 10,
                left: 20,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "${event.eventName}",
                      style: textTheme(context).headlineSmall?.copyWith(
                          color: colorScheme(context).surface,
                          fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      "${event.description}",
                      style: textTheme(context).titleSmall?.copyWith(
                          color: colorScheme(context).surface,
                          fontWeight: FontWeight.w400),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
