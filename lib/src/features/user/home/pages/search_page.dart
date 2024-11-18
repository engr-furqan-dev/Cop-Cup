import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/app_images.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_app_bar.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  List<String> recentSearches = [
    'Event Party Night',
    'Live Music Events',
    'Concerts Near Me',
    'Weekend Events',
  ];
  List<String> filteredSearches = [];
  TextEditingController searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    filteredSearches = recentSearches;
    searchController.addListener(() {
      filterSearchResults(searchController.text);
    });
  }

  void filterSearchResults(String query) {
    if (query.isEmpty) {
      setState(() {
        filteredSearches = recentSearches;
      });
    } else {
      setState(() {
        filteredSearches = recentSearches
            .where((item) => item.toLowerCase().contains(query.toLowerCase()))
            .toList();
      });
    }
  }

  void deleteSearchItem(String item) {
    setState(() {
      recentSearches.remove(item);
      filteredSearches = recentSearches;
    });
  }

  @override
  Widget build(BuildContext context) {
    final search = TextEditingController();
    return Scaffold(
        appBar: CustomAppBar(
          title: AppLocalizations.of(context)!.searchHere,
          onLeadingPressed: () {
            context.pop();
          },
        ),
        body: Padding(
            padding: const EdgeInsets.all(16.0),
            child: SingleChildScrollView(
              child: Column(children: [
                Container(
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
                            hintText:
                                AppLocalizations.of(context)!.searchBarHint,
                            hintStyle: textTheme(context).titleSmall?.copyWith(
                                color: colorScheme(context)
                                    .onSurface
                                    .withOpacity(0.3),
                                fontWeight: FontWeight.w700),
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
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              SvgPicture.asset(
                                AppIcons.filterIcon,
                                height: 20,
                                width: 20,
                              ),
                            ],
                          )),
                    ],
                  ),
                ),
                SizedBox(
                  height: 20,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      AppLocalizations.of(context)!.recentsSearch,
                      style: textTheme(context).titleSmall?.copyWith(
                          fontWeight: FontWeight.w600,
                          color: colorScheme(context).onSurface),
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
                          const SizedBox(width: 10),
                          const Icon(Icons.arrow_forward_ios, size: 15),
                        ],
                      ),
                    )
                  ],
                ),
                SizedBox(height: 10),
                ListView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: filteredSearches.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 15.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            filteredSearches[index],
                            style: textTheme(context).titleSmall?.copyWith(
                                fontWeight: FontWeight.w600,
                                color: colorScheme(context)
                                    .onSurface
                                    .withOpacity(0.6)),
                          ),
                          GestureDetector(
                            onTap: () {
                              deleteSearchItem(filteredSearches[index]);
                            },
                            child: Icon(Icons.close,
                                color: colorScheme(context)
                                    .onSurface
                                    .withOpacity(0.6)),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ]),
            )));
  }
}
