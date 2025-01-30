import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/app_colors.dart';
import 'package:flutter_application_copcup/src/common/constants/app_images.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_svg/svg.dart';

class ShowCategoryMobileLayout extends StatelessWidget {
  const ShowCategoryMobileLayout({super.key});

  @override
  Widget build(BuildContext context) {
    var m = MediaQuery.of(context).size;
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              decoration: BoxDecoration(
                  color: AppColor.appGreyColor.withOpacity(.08),
                  borderRadius:
                      BorderRadius.vertical(top: Radius.circular(12))),
              height: 50,
              width: m.width,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 18.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Category',
                      style: textTheme(context).bodySmall?.copyWith(
                          color: colorScheme(context).onSurface,
                          fontSize: m.width * 0.025,
                          fontWeight: FontWeight.w600),
                    ),
                    Icon(
                      Icons.arrow_drop_down,
                      size: 30,
                    )
                  ],
                ),
              ),
            ),
            Container(
              height: m.height * 0.5,
              width: double.infinity,
              decoration: BoxDecoration(
                  border: Border.all(
                      color: AppColor.appGreyColor.withOpacity(.08))),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: SingleChildScrollView(
                  child: DataTable(
                      columnSpacing: m.width * 0.12,
                      columns: [
                        _buildHeaderCell(
                          'Category name',
                          m.width * 0.25,
                          context,
                          false,
                        ),
                        _buildHeaderCell(
                            'Discription', width * 0.25, context, false),
                        _buildHeaderCell(
                            'Actions', width * 0.15, context, true),
                      ],
                      rows: List.generate(
                          15,
                          (index) => DataRow(
                                cells: [
                                  DataCell(SizedBox(
                                    width: m.width * 0.25,
                                    child: Text(
                                      ' incomingrequests.name,',
                                      overflow: TextOverflow.ellipsis,
                                      style: textTheme(context)
                                          .labelMedium
                                          ?.copyWith(
                                              color: colorScheme(context)
                                                  .onSurface,
                                              fontSize: m.width * 0.018,
                                              fontWeight: FontWeight.w400),
                                    ),
                                  )),
                                  DataCell(SizedBox(
                                    width: m.width * 0.25,
                                    child: Text(
                                      'Soft drinks, coffees, teas, beers, and ales',
                                      overflow: TextOverflow.ellipsis,
                                      style: textTheme(context)
                                          .labelMedium
                                          ?.copyWith(
                                              color: colorScheme(context)
                                                  .onSurface,
                                              fontSize: m.width * 0.017,
                                              fontWeight: FontWeight.w400),
                                    ),
                                  )),
                                  DataCell(Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      SvgPicture.asset(
                                        AppIcons.editIcon,
                                        height: 13,
                                        color: colorScheme(context).onSurface,
                                      ),
                                      SizedBox(
                                        width: 20,
                                      ),
                                      SvgPicture.asset(
                                        AppIcons.deleteIcon1,
                                        color: colorScheme(context).onSurface,
                                        height: 15,
                                      ),
                                    ],
                                  ))
                                ],
                              ))),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  DataColumn _buildHeaderCell(
    String title,
    double width,
    context,
    bool isCenter,
  ) {
    var m = MediaQuery.of(context).size;
    return DataColumn(
      label: SizedBox(
        width: width,
        child: isCenter
            ? Center(
                child: Text(
                  title,
                  style: textTheme(context).labelMedium?.copyWith(
                      color: colorScheme(context).onSurface,
                      fontWeight: FontWeight.w600,
                      fontSize: m.width * 0.02),
                ),
              )
            : Text(
                title,
                style: textTheme(context).labelMedium?.copyWith(
                    color: colorScheme(context).onSurface,
                    fontWeight: FontWeight.w600,
                    fontSize: m.width * 0.02),
              ),
      ),
    );
  }
}
