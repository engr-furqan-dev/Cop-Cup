import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/features/responsible/add_event/controller/event_controller.dart';
import 'package:flutter_application_copcup/src/features/responsible/add_event_catagory/controller/event_category_controller.dart';
import 'package:flutter_application_copcup/src/features/user/home/provider/catagory_provider.dart';
import 'package:flutter_application_copcup/src/features/user/home/widgets/catagory_item.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../../common/widgets/custom_app_bar.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class AllCategoriesPage extends StatefulWidget {
  const AllCategoriesPage({super.key});

  @override
  _AllCategoriesPageState createState() => _AllCategoriesPageState();
}

class _AllCategoriesPageState extends State<AllCategoriesPage> {
  final categoryProvider = CategoryProvider();

  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      getEventsCategory();
      getEvents();
    });
    super.initState();
  }

  getEventsCategory() async {
    final provider =
        Provider.of<EventCategoryController>(context, listen: false);
    await provider.getUserCategoryList();
  }

  getEvents() async {
    final provider = Provider.of<EventController>(context, listen: false);
    await provider.getUserEventList();
    print(provider.eventList);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: AppLocalizations.of(context)!.allCategoriesTitle,
        onLeadingPressed: () {
          context.pop();
        },
      ),
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: Consumer<EventCategoryController>(
          builder: (context, provider, child) {
            return GridView.builder(
              shrinkWrap: true,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 4,
                crossAxisSpacing: 10.0,
                mainAxisSpacing: 10.0,
                childAspectRatio: 0.8,
              ),
              itemCount: provider.eventCategoryList.length,
              itemBuilder: (context, index) {
                print(provider.eventCategoryList);

                final category = provider.eventCategoryList[index];
                final isSelected =
                    provider.selectedCategory == category.categoryName;

                return CategoryItem(
                  category: category,
                  isSelected: isSelected,
                  onTap: () {
                    provider.selectCategory(category.categoryName!);
                  },
                );
              },
            );
          },
        ),
      ),
    );
  }
}
