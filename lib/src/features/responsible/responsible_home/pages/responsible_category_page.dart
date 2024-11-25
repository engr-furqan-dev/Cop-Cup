import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/app_colors.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_app_bar.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_container.dart';
import 'package:flutter_application_copcup/src/core/api_end_points.dart';
import 'package:flutter_application_copcup/src/features/common_apis/controller/event_category_controller.dart';
import 'package:flutter_application_copcup/src/routes/go_router.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';
import '../../../../common/widgets/custom_buton.dart';

class ResponsibleCategoryPage extends StatefulWidget {
  const ResponsibleCategoryPage({super.key});

  @override
  State<ResponsibleCategoryPage> createState() =>
      _ResponsibleCategoryPageState();
}

class _ResponsibleCategoryPageState extends State<ResponsibleCategoryPage> {
  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      getEventsCategory();
    });
    super.initState();
  }

  getEventsCategory() async {
    final provider =
        Provider.of<EventCategoryController>(context, listen: false);
    await provider.getCategoryList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: CustomAppBar(
          title: 'All Categories',
          onLeadingPressed: () {
            Navigator.pop(context);
          },
        ),
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 15.0),
          child: Column(
            children: [
              Expanded(
                child: Consumer<EventCategoryController>(
                  builder: (context, provider, child) {
                    if (provider.isEventCategoryLoading) {
                      return Center(
                        child: CircularProgressIndicator(),
                      );
                    }

                    return GridView.builder(
                      itemCount: provider.eventCategoryList.length,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 4, childAspectRatio: 0.8),
                      itemBuilder: (context, index) {
                        final category = provider.eventCategoryList[index];
                        if (provider.eventCategoryList.isEmpty) {
                          return Center(
                            child: Text("No Category Found"),
                          );
                        }
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            CustomContainer(
                              height: 73,
                              onTap: () async {
                                provider.selectCategory(category.categoryName!);
                                final result = await context.pushNamed(
                                  AppRoute.responsibleManageCategoryPage,
                                  extra: category,
                                );
                                print(result);
                                if (result == true) {
                                  await provider.getCategoryList();
                                }
                              },
                              width: 75,
                              borderRadius: 5,
                              color: provider.selectedCategory ==
                                      category.categoryName
                                  ? colorScheme(context).secondary
                                  : AppColor.categoryColor,
                              child: CachedNetworkImage(
                                imageUrl:
                                    "${ApiEndpoints.baseImageUrl}/${category.image}",
                                width: double.infinity,
                                placeholder: (context, url) =>
                                    Shimmer.fromColors(
                                  baseColor: Colors.grey[300]!,
                                  highlightColor: Colors.grey[100]!,
                                  child: Container(
                                    color: Colors.grey[300],
                                  ),
                                ),
                                errorWidget: (context, url, error) =>
                                    Icon(Icons.error),
                              ),
                            ),
                            Text(
                              category.categoryName!,
                              style: textTheme(context).labelLarge?.copyWith(
                                  letterSpacing: 0.2,
                                  fontSize: 12,
                                  color: colorScheme(context).onSurface),
                            )
                          ],
                        );
                      },
                    );
                  },
                ),
              ),
              CustomButton(
                height: 55,
                iconColor: colorScheme(context).secondary,
                backgroundColor: colorScheme(context).secondary,
                text: 'Add Category',
                onPressed: () {
                  context.pushNamed(AppRoute.responsibleAddCategoryPage);
                },
              ),
              SizedBox(
                height: 40,
              )
            ],
          ),
        ));
  }
}
