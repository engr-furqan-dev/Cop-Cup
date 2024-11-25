import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_application_copcup/src/features/common_apis/model/event_category_model.dart';
import 'package:flutter_application_copcup/src/features/user/home/provider/favourite_provider.dart';
import 'package:flutter_application_copcup/src/features/user/search/models/event.dart';
import 'package:provider/provider.dart';

class EventCard extends StatelessWidget {
  final Event event;

  const EventCard({Key? key, required this.event}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final favoritesProvider = Provider.of<FavoritesProvider>(context);
    final isFavorite = favoritesProvider.isFavorite(event.title);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      child: Stack(
        children: [
          Container(
            height: 200,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              image: DecorationImage(
                image: NetworkImage(event.imageurl),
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
              child: GestureDetector(
                onTap: () {
                  favoritesProvider.toggleFavorite(event.title);
                },
                child: Icon(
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
                  event.title,
                  style: textTheme(context).headlineSmall?.copyWith(
                      color: colorScheme(context).surface,
                      fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 5),
                Text(
                  event.location,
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
