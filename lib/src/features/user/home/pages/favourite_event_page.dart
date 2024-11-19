import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_app_bar.dart';
import 'package:flutter_application_copcup/src/features/user/home/provider/favourite_provider.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class FavoritesEventsPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: AppLocalizations.of(context)!.favoritesEventsTitle,
        onLeadingPressed: () {
          context.pop();
        },
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 16),
            Text(
              AppLocalizations.of(context)!.favoriteEventsSubtitle,
              style: textTheme(context).headlineSmall?.copyWith(
                  color: colorScheme(context).onSurface.withOpacity(0.4),
                  fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 25),
            Expanded(
              child: GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio: 0.8,
                ),
                itemCount: events.length,
                itemBuilder: (context, index) {
                  return EventCard(event: events[index]);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class EventCard extends StatelessWidget {
  final Event event;

  const EventCard({Key? key, required this.event}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final favoritesProvider = Provider.of<FavoritesProvider>(context);
    final isFavorite = favoritesProvider.isFavorite(event.title);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Stack(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(
                event.imageUrl,
                height: 120,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            Positioned(
              top: 8,
              right: 8,
              child: CircleAvatar(
                radius: 18,
                backgroundColor: colorScheme(context).surface,
                child: GestureDetector(
                  onTap: () {
                    favoritesProvider.toggleFavorite(event.title);
                  },
                  child: Icon(
                    isFavorite ? Icons.favorite : Icons.favorite_outline,
                    size: 19,
                    color: Colors.red,
                  ),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Text(
          event.title,
          style: textTheme(context).titleSmall?.copyWith(
              color: colorScheme(context).primary, fontWeight: FontWeight.w500),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 4),
        Text(
          event.description,
          style: textTheme(context).bodySmall?.copyWith(
              color: colorScheme(context).onSurface.withOpacity(0.4),
              fontWeight: FontWeight.w300),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}

class Event {
  final String title;
  final String description;
  final String imageUrl;

  Event(
      {required this.title, required this.description, required this.imageUrl});
}

final List<Event> events = [
  Event(
    title: "Culture Fusion Fest",
    description: "Lorem ipsum dolor sit amet, consectetur.",
    imageUrl:
        "https://www.bpmcdn.com/f/files/surrey/burns/july-2024/surrey-fusion-festival/20240720-surrey-fusion-festival-ab-0065.jpg;w=960;h=640;bgcolor=000000",
  ),
  Event(
    title: "GreenTech Expo",
    description: "Lorem ipsum dolor sit amet, consectetur.",
    imageUrl:
        "https://www.eurofresh-distribution.com/wp-content/uploads/2022/04/Greentech-179-scaled.jpg",
  ),
  Event(
    title: "Visionary Ventures",
    description: "Lorem ipsum dolor sit amet, consectetur.",
    imageUrl:
        "https://img.freepik.com/premium-photo/visionary-ventures-exploring-innovation_636537-99701.jpg",
  ),
  Event(
    title: "Career Catalyst",
    description: "Lorem ipsum dolor sit amet, consectetur.",
    imageUrl: "https://i.ytimg.com/vi/UtO3T0idtRk/sddefault.jpg",
  ),
  Event(
    title: "EcoFest Expo",
    description: "Lorem ipsum dolor sit amet, consectetur.",
    imageUrl:
        "https://ecofest.org.nz/wp-content/uploads/2024/01/20230318_100025-1-1000x1333.jpg",
  ),
  Event(
    title: "Culture Fusion Fest",
    description: "Lorem ipsum dolor sit amet, consectetur.",
    imageUrl:
        "https://www.bpmcdn.com/f/files/surrey/burns/july-2024/surrey-fusion-festival/20240720-surrey-fusion-festival-ab-0065.jpg;w=960;h=640;bgcolor=000000",
  ),
];
