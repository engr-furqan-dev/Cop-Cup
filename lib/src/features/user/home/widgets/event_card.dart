import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_application_copcup/src/features/user/home/controller/favourite_controller.dart';

import 'package:flutter_application_copcup/src/models/event_model.dart';
import 'package:provider/provider.dart';

class EventCard extends StatelessWidget {
  final EventModel event;

  const EventCard({Key? key, required this.event}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final favoritesController = Provider.of<FavouriteController>(context);
    final isFavorite = favoritesController.isFavorite(event.id.toString());

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      child: Stack(
        children: [
          Container(
            height: 200,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              image: DecorationImage(
                image: NetworkImage("${event.image}"),
                fit: BoxFit.cover,
              ),
            ),
          ),
          Positioned(
            top: 10,
            right: 10,
            child: CircleAvatar(
              radius: 25,
              backgroundColor: colorScheme(context).surface.withOpacity(0.2),
              child: IconButton(
                onPressed: () {
                  if (favoritesController.isFavoritesLoading) return;
                  if (isFavorite) {
                    favoritesController.removeFavorite(
                        context: context, id: event.id.toString());
                    favoritesController.isFavorite(event.id.toString());
                  } else {
                    favoritesController.addFavorite(
                        context: context, id: event.id.toString());
                  }
                },
                icon: favoritesController.isFavoritesLoading
                    ? CircularProgressIndicator(
                        color: Colors.white, strokeWidth: 2)
                    : Icon(
                        isFavorite ? Icons.favorite : Icons.favorite_outline,
                        size: 23,
                        color: Colors.white,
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
  }
}
