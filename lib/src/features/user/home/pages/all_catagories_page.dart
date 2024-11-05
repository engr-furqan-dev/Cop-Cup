import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/app_images.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_app_bar.dart';
import 'package:flutter_application_copcup/src/features/user/home/provider/catagory_provider.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class AllCategoriesPage extends StatelessWidget {
  const AllCategoriesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => CategoryProvider(),
      child: Scaffold(
        appBar: CustomAppBar(
          title: "All Categories",
          onLeadingPressed: () {
            context.pop();
          },
        ),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Consumer<CategoryProvider>(
            builder: (context, categoryProvider, child) {
              return GridView.builder(
                shrinkWrap: true,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 4,
                  crossAxisSpacing: 10.0,
                  mainAxisSpacing: 10.0,
                  childAspectRatio: 0.8,
                ),
                itemCount: 12, // Change this if you have a dynamic count
                itemBuilder: (context, index) {
                  // Build category widget using the provider's selected index
                  return GestureDetector(
                    onTap: () {
                      categoryProvider.selectCategory(index);
                    },
                    child: _buildCategoryItem(
                      context,
                      categoryProvider.selectedIndex,
                      index,
                    ),
                  );
                },
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildCategoryItem(
      BuildContext context, int selectedIndex, int index) {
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

    Map<String, String> category = categories[index];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            height: 75,
            width: 75,
            decoration: BoxDecoration(
              color: selectedIndex == index
                  ? colorScheme(context).primary
                  : Colors.white,
              shape: BoxShape.circle,
              border: Border.all(
                color: colorScheme(context).onSurface.withOpacity(0.5),
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                CircleAvatar(
                  radius: 20,
                  backgroundImage: AssetImage(category['icon']!),
                ),
              ],
            ),
          ),
          const SizedBox(height: 5),
          Text(category['label']!, style: const TextStyle(fontSize: 12)),
        ],
      ),
    );
  }
}
