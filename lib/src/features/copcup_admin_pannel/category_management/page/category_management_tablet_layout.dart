import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/category_management/controller/category_management_controller.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/create_category/page/manage_category_tablet_layout.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/create_category/page/manage_category_desktop_layout.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/show_category/page/show_category_tablet_layout.dart';
import 'package:provider/provider.dart';

class CategoryManagementTabletLayout extends StatelessWidget {
  CategoryManagementTabletLayout({super.key});

  PageController pageController = PageController();
  @override
  Widget build(BuildContext context) {
    var m = MediaQuery.of(context).size;
    final provider = Provider.of<CategoryManagementController>(context);
    return Expanded(
      // margin: EdgeInsets.only(right: 15),
      child: Padding(
        padding: const EdgeInsets.only(left: 10.0),
        child: Column(
          children: [
            Consumer<CategoryManagementController>(
              builder: (context, value, child) => Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: List.generate(
                      2,
                      (index) => Padding(
                        padding: const EdgeInsets.only(right: 15.0),
                        child: GestureDetector(
                          onTap: () {
                            value.updatePageIndex(index);
                            if (value.pageIndex == 0) {
                              pageController.jumpToPage(0);
                            } else {
                              pageController.jumpToPage(1);
                            }
                          },
                          child: Text(
                            index == 0 ? 'Manage Category' : 'Create Category',
                            style: textTheme(context).bodyMedium?.copyWith(
                                color: value.pageIndex == index
                                    ? colorScheme(context).onSurface
                                    : colorScheme(context)
                                        .onSurface
                                        .withOpacity(.6),
                                fontSize: m.width * 0.016,
                                fontWeight: FontWeight.w600),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 20,
            ),
            Expanded(
                child: PageView(
              controller: pageController,
              onPageChanged: (val) {
                provider.updatePageIndex(val);
              },
              children: [
                MangaeCategoryTabletLayout(),
                ShowCategoryTabletLayout(),
                // EventCategoryDesktopLayout(),
              ],
            ))
          ],
        ),
      ),
    );
  }
}
