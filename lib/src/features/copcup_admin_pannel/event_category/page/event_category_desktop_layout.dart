import 'package:flutter/material.dart';

import 'package:flutter_application_copcup/src/common/constants/app_images.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_container.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/event_category/controller/event_category_controller.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/event_category/model/event_category_model.dart';
import 'package:provider/provider.dart';

class EventCategoryDesktopLayout extends StatelessWidget {
  const EventCategoryDesktopLayout({super.key});

  @override
  Widget build(BuildContext context) {
    var m = MediaQuery.of(context).size;
    return Expanded(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 8.0),
        child: Column(
          children: [
            Expanded(
                child: Consumer<SelectEventCategoryController>(
              builder: (context, value, child) => ListView.builder(
                itemCount: eventCategoryList.length,
                shrinkWrap: true,
                itemBuilder: (context, index) => Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: CustomContainer(
                    onTap: () {
                      value.updateCategoryIndex(index);
                    },
                    height: 50,
                    width: double.infinity,
                    borderRadius: 12,
                    color: colorScheme(context).surface,
                    borderColor: colorScheme(context).onSurface.withOpacity(.1),
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 18),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            eventCategoryList[index].categoryName,
                            style: textTheme(context).bodySmall?.copyWith(
                                  color: colorScheme(context).onSurface,
                                  fontSize: m.width * 0.011,
                                ),
                          ),
                          value.selectCategoryIndex[index]
                              ? Image.asset(
                                  AppImages.tickImages,
                                  height: 20,
                                )
                              : SizedBox()
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            )),
            SizedBox(
              height: 30,
            )
          ],
        ),
      ),
    );
  }
}
