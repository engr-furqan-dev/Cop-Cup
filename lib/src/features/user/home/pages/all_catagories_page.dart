import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/app_images.dart';

import 'package:flutter_application_copcup/src/common/widgets/custom_app_bar.dart';
import 'package:flutter_application_copcup/src/features/user/home/model/catagory_model.dart';
import 'package:flutter_application_copcup/src/features/user/home/provider/catagory_provider.dart';
import 'package:flutter_application_copcup/src/features/user/home/widgets/catagory_item.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class AllCategoriesPage extends StatelessWidget {
  const AllCategoriesPage({super.key});

  @override
  Widget build(BuildContext context) {
    List<Category> categories = [
      Category(icon: AppImages.festivalsImage, label: 'Festival'),
      Category(icon: AppImages.carnivalsImage, label: 'Carnivals'),
      Category(icon: AppImages.nightClubsImage, label: 'Night Clubs'),
      Category(icon: AppImages.concertImage, label: 'Concerts'),
      Category(icon: AppImages.artShowsImage, label: 'Art shows'),
      Category(icon: AppImages.culturalEvensImage, label: 'Cultural Events'),
      Category(icon: AppImages.outDoorEvents, label: 'Outdoor Events'),
      Category(icon: AppImages.workShopsEvents, label: 'Workshops'),
      Category(icon: AppImages.sportingEvents, label: 'Sporting Events'),
      Category(icon: AppImages.fairExpos, label: 'Fairs and Expos'),
      Category(icon: AppImages.filmScreening, label: 'Film Screenings'),
      Category(icon: AppImages.musicFestivals, label: 'Music Festivals'),
    ];
    return ChangeNotifierProvider(
      create: (context) => CategoryProvider(),
      child: Scaffold(
        appBar: CustomAppBar(
          title: AppLocalizations.of(context)!.allCategoriesTitle,
          onLeadingPressed: () {
            context.pop();
          },
        ),
        body: Padding(
          padding: const EdgeInsets.all(10),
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
                  final category = categories[index];
                  final isSelected =
                      categoryProvider.selectedCategory == category.label;

                  return CategoryItem(
                    category: category,
                    isSelected: isSelected,
                    onTap: () {
                      categoryProvider.selectCategory(category.label);
                    },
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
      padding: const EdgeInsets.symmetric(horizontal: 5),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Container(
          //   height: 120,
          //   width: 110,
          //   decoration: BoxDecoration(
          //     color: selectedIndex == index
          //         ? colorScheme(context).primary
          //         : Colors.white,
          //     shape: BoxShape.circle,
          //     border: Border.all(
          //       color: colorScheme(context).onSurface.withOpacity(0.5),
          //     ),
          //   ),
          //   child: Column(
          //     mainAxisAlignment: MainAxisAlignment.center,
          //     crossAxisAlignment: CrossAxisAlignment.center,
          //     children: [
          //       CircleAvatar(
          //         radius: 20,
          //         backgroundImage: AssetImage(category['icon']!),
          //       ),
          //     ],
          //   ),
          // ),
          // const SizedBox(height: 5),
          // Text(category['label']!, style: const TextStyle(fontSize: 10)),
        ],
      ),
    );
  }
}
