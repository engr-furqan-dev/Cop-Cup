import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/app_images.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_application_copcup/src/routes/go_router.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

class UserHomePage extends StatelessWidget {
  const UserHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF6A1B9A),
        elevation: 0,
        leading: IconButton(
          icon: SvgPicture.asset(
            AppIcons.menuIcon,
            height: 15,
            width: 15,
          ),
          onPressed: () {},
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.all(8.0),
            child: CircleAvatar(
              backgroundImage: NetworkImage(
                  'https://media.istockphoto.com/id/1396644902/photo/businesswoman-posing-and-smiling-during-a-meeting-in-an-office.jpg?s=612x612&w=0&k=20&c=7wzUE1CRFOccGnps-XZWOJIyDvqA3xGbL2c49PU5_m8='),
            ),
          )
        ],
      ),
      body: Column(
        children: [
          Container(
            height: size.height * 0.2,
            decoration: const BoxDecoration(
              color: Color(0xFF6A1B9A),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(30),
                bottomRight: Radius.circular(30),
              ),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    height: 65,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(30),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Row(
                      children: [
                        const Icon(Icons.search_outlined, color: Colors.grey),
                        Expanded(
                          child: TextField(
                            decoration: InputDecoration(
                              hintText: 'What are you looking for?',
                              hintStyle: textTheme(context)
                                  .labelSmall
                                  ?.copyWith(
                                      color: colorScheme(context)
                                          .onSurface
                                          .withOpacity(0.3),
                                      fontWeight: FontWeight.w400),
                              border: InputBorder.none,
                              contentPadding:
                                  const EdgeInsets.symmetric(horizontal: 10),
                            ),
                          ),
                        ),
                        VerticalDivider(
                          color: Colors.grey.shade400,
                          thickness: 1,
                          width: 20,
                        ),
                        const Icon(Icons.location_on, color: Colors.grey),
                        const SizedBox(width: 4),
                        Text("NYC",
                            style: TextStyle(color: Colors.grey.shade600)),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Events Categories',
                    style: textTheme(context).titleMedium?.copyWith(
                        color: colorScheme(context).onSurface.withOpacity(0.9),
                        fontWeight: FontWeight.w600)),
                TextButton(
                    onPressed: () {
                      context.pushNamed(AppRoute.allCatagoriesPage);
                    },
                    child: const Text('SEE ALL'))
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Container(
              height: 80,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: _buildCategoryList(),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Events for you',
                    style: textTheme(context).titleMedium?.copyWith(
                        color: colorScheme(context).onSurface.withOpacity(0.9),
                        fontWeight: FontWeight.w600)),
                TextButton(onPressed: () {}, child: const Text('SEE ALL'))
              ],
            ),
          ),
          Expanded(
            child: ListView(
              children: [
                _buildEventCard(
                  'Gourmet Bites',
                  '1234 Market street, San Francisco, CA 94104',
                  'assets/event1.jpg',
                ),
                _buildEventCard(
                  'Concert Vibes',
                  'Music Festival, Central Park, NYC',
                  'assets/event2.jpg',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _buildCategoryList() {
    List<Map<String, String>> categories = [
      {'icon': AppImages.festivalsImage, 'label': 'Festival'},
      {'icon': AppImages.carnivalsImage, 'label': 'Carnivals'},
      {'icon': AppImages.nightClubsImage, 'label': 'Night Clubs'},
      {'icon': AppImages.concertImage, 'label': 'Concerts'},
      {'icon': AppImages.artShowsImage, 'label': 'Art shows'},
      {'icon': AppImages.culturalEvensImage, 'label': 'Cultural Events'},
      {'icon': AppImages.outDoorEvents, 'label': 'Outdoor Events'},
      {'icon': AppImages.workShopsEvents, 'label': 'Workshops'},
      {'icon': AppImages.sportingEvents, 'label': 'Sporting Events'},
      {'icon': AppImages.fairExpos, 'label': 'Fairs and Expos'},
      {'icon': AppImages.filmScreening, 'label': 'Film Screenings'},
      {'icon': AppImages.musicFestivals, 'label': 'Music Festivals'},
    ];

    return categories.map((category) {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8),
        child: Column(
          children: [
            CircleAvatar(
              radius: 25,
              backgroundImage: AssetImage(category['icon']!),
            ),
            const SizedBox(height: 5),
            Text(category['label']!, style: const TextStyle(fontSize: 12)),
          ],
        ),
      );
    }).toList();
  }

  Widget _buildEventCard(String title, String location, String imagePath) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Stack(
        children: [
          Container(
            height: 200,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              image: DecorationImage(
                image: AssetImage(imagePath),
                fit: BoxFit.cover,
              ),
            ),
          ),
          const Positioned(
            top: 10,
            right: 10,
            child: Icon(Icons.favorite_border, color: Colors.white),
          ),
          Positioned(
            bottom: 10,
            left: 10,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  location,
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
