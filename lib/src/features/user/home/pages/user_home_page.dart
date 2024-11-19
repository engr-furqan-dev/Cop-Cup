import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/app_images.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';

import 'package:flutter_application_copcup/src/features/user/home/model/catagory_model.dart';

import 'package:flutter_application_copcup/src/features/user/home/provider/catagory_provider.dart';

import 'package:flutter_application_copcup/src/features/user/home/widgets/catagory_item.dart';
import 'package:flutter_application_copcup/src/features/user/home/widgets/custom_drawer.dart';
import 'package:flutter_application_copcup/src/features/user/home/widgets/event_card.dart';
import 'package:flutter_application_copcup/src/routes/go_router.dart';
import 'package:flutter_launcher_icons/xml_templates.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:provider/provider.dart';
import '../../search/models/event.dart';

class UserHomePage extends StatelessWidget {
  const UserHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final categoryProvider = Provider.of<CategoryProvider>(context);
    List<Event> events = [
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
      Event(
          title: 'Food Festival',
          location: 'Los Angeles 1234 Market street',
          imageurl:
              'https://amazingfoodanddrink.com/wp-content/uploads/2022/10/a-vibrant-and-lively-outdoor-food-festival-scene-w-Im60X1KFQ12louNEI8Nj7g-2XGmCU7lRTqgxZsfmMQ7Pw.jpeg'),
    ];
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

    return Scaffold(
      appBar: AppBar(
        backgroundColor: colorScheme(context).primary,
        elevation: 0,
        leading: Builder(
          builder: (context) {
            return IconButton(
              icon: SvgPicture.asset(
                AppIcons.menuIcon,
                height: 15,
                width: 15,
              ),
              onPressed: () {
                Scaffold.of(context).openDrawer();
              },
            );
          },
        ),
        actions: [
          Padding(
            padding: EdgeInsets.all(8.0),
            child: InkWell(
              onTap: () {
                context.pushNamed(AppRoute.userProfilePage);
              },
              child: CircleAvatar(
                backgroundImage: NetworkImage(
                    'https://media.istockphoto.com/id/1396644902/photo/businesswoman-posing-and-smiling-during-a-meeting-in-an-office.jpg?s=612x612&w=0&k=20&c=7wzUE1CRFOccGnps-XZWOJIyDvqA3xGbL2c49PU5_m8='),
              ),
            ),
          )
        ],
      ),
      drawer: CustomDrawer(),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              height: size.height * 0.2,
              decoration: BoxDecoration(
                color: colorScheme(context).primary,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(30),
                  bottomRight: Radius.circular(30),
                ),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      height: 68,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(30),
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 9),
                      child: Row(
                        children: [
                          SvgPicture.asset(
                            AppIcons.searchGreyIcon,
                            height: 15,
                            width: 15,
                          ),
                          Flexible(
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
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
                                ),
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(
                                right: 10, top: 10, bottom: 10),
                            child: VerticalDivider(
                              color: Colors.grey.shade400,
                              thickness: 1,
                            ),
                          ),
                          const Icon(Icons.location_on, color: Colors.grey),
                          Flexible(
                            child: Text(
                              "New York, NYC",
                              style: textTheme(context).labelSmall?.copyWith(
                                  color: colorScheme(context)
                                      .onSurface
                                      .withOpacity(0.3),
                                  fontWeight: FontWeight.w400),
                            ),
                          ),
                          SizedBox(
                            width: 7,
                          ),
                          CircleAvatar(
                            radius: 20,
                            backgroundColor: colorScheme(context).primary,
                            child: SvgPicture.asset(
                              AppIcons.filterIcon,
                              height: 14,
                              width: 14,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(AppLocalizations.of(context)!.eventsCategoriesTitle,
                      style: textTheme(context).titleMedium?.copyWith(
                          color:
                              colorScheme(context).onSurface.withOpacity(0.9),
                          fontWeight: FontWeight.w600)),
                  SizedBox(
                    width: 10,
                  ),
                  TextButton(
                    onPressed: () {
                      context.pushNamed(AppRoute.allCatagoriesPage);
                    },
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          AppLocalizations.of(context)!.seeAllButton,
                          style: textTheme(context).labelMedium?.copyWith(
                              color: colorScheme(context).primary,
                              fontWeight: FontWeight.w800),
                        ),
                        const SizedBox(width: 5),
                        const Icon(Icons.arrow_forward_ios, size: 15),
                      ],
                    ),
                  )
                ],
              ),
            ),
            Container(
              height: 110,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(vertical: 10),
                itemCount: categories.length,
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
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(AppLocalizations.of(context)!.eventsForYouTitle,
                      style: textTheme(context).titleMedium?.copyWith(
                          color:
                              colorScheme(context).onSurface.withOpacity(0.9),
                          fontWeight: FontWeight.w600)),
                  SizedBox(
                    width: 10,
                  ),
                  TextButton(
                    onPressed: () {},
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          AppLocalizations.of(context)!.seeAllButton,
                          style: textTheme(context).labelMedium?.copyWith(
                              color: colorScheme(context).primary,
                              fontWeight: FontWeight.w800),
                        ),
                        const SizedBox(width: 5),
                        const Icon(Icons.arrow_forward_ios, size: 15),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            ListView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              padding: const EdgeInsets.symmetric(vertical: 10),
              itemCount: events.length,
              itemBuilder: (context, index) {
                return EventCard(event: events[index]);
              },
            ),
          ],
        ),
      ),
    );
  }
}
