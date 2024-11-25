import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/features/common_apis/controller/event_category_controller.dart';
import 'package:flutter_application_copcup/src/features/common_apis/controller/event_controller.dart';
import 'package:flutter_application_copcup/src/features/common_apis/model/event_model.dart';
import 'package:provider/provider.dart';

class DemoPage extends StatefulWidget {
  const DemoPage({super.key});

  @override
  State<DemoPage> createState() => _DemoPageState();
}

class _DemoPageState extends State<DemoPage> {
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      getEvents();
    });
    super.initState();
  }

  // getEventsCategory() async {
  //   final provider =
  //       Provider.of<EventCategoryController>(context, listen: false);
  //   await provider.getCategoryList();
  // }

  getEvents() async {
    final provider = Provider.of<EventController>(context, listen: false);
    await provider.getEventList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Consumer<EventController>(
        builder: (context, provider, child) {
          if (provider.isEventLoading) {
            return Center(
              child: CircularProgressIndicator(),
            );
          }
          return Container(
            height: 110,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(vertical: 10),
              itemCount: provider.eventList.length,
              itemBuilder: (context, index) {
                print(provider.eventList);
                // final category = categories[index];
                // final isSelected =
                //     categoryProvider.selectedCategory == category.label;
                final category = provider.eventList[index];
                final isSelected = false;
                //     provider.selectedCategory == category.categoryName;
                // return CategoryItem(
                //   category: category,
                //   isSelected: isSelected,
                //   onTap: () {
                //     categoryProvider.selectCategory(category.categoryName!);
                //   },
                // );
                return GestureDetector(
                  onTap: () {
                    // provider.selectCategory(category.categoryName!);
                  },
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 2),
                    child: Column(
                      children: [
                        Container(
                          height: 60,
                          width: 70,
                          decoration: BoxDecoration(
                            color: isSelected
                                ? Theme.of(context).colorScheme.primary
                                : Theme.of(context).colorScheme.surface,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: isSelected
                                  ? Theme.of(context).colorScheme.primary
                                  : Theme.of(context)
                                      .colorScheme
                                      .onSurface
                                      .withOpacity(0.5),
                            ),
                          ),
                          child: Center(
                            child: Image.network(
                              category.image,
                              height: 26,
                              width: 26,
                            ),
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          category.eventName,
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: isSelected
                                ? FontWeight.bold
                                : FontWeight.normal,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
