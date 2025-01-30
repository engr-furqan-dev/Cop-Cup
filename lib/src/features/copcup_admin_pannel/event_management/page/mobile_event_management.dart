import 'package:flutter/material.dart';

import 'package:flutter_application_copcup/src/common/constants/app_images.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_container.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/event_management/controller/event_management_provider.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/create_category/page/manage_category_mobile_layout.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter_application_copcup/src/common/constants/app_colors.dart';
import 'package:provider/provider.dart';

class MobileEventManagement extends StatelessWidget {
  MobileEventManagement({super.key});

  PageController pageController = PageController();
  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<EventManagementProvider>(context);
    var m = MediaQuery.of(context).size;
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    const rowHeight = 50.0;
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Consumer<EventManagementProvider>(
                builder: (context, value, child) => Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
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
                                  index == 0
                                      ? 'Manage Events'
                                      : 'Manage Category',
                                  style: textTheme(context)
                                      .bodyMedium
                                      ?.copyWith(
                                          color: value.pageIndex == index
                                              ? colorScheme(context).onSurface
                                              : colorScheme(context)
                                                  .onSurface
                                                  .withOpacity(.6),
                                          fontSize: m.width * 0.03,
                                          fontWeight: FontWeight.w600),
                                ),
                              ),
                            ),
                          ),
                        ),
                        value.pageIndex == 0
                            ? Text(
                                'Administer and oversee user accounts and privileges within the platform.',
                                style: textTheme(context).bodyMedium?.copyWith(
                                    color: colorScheme(context)
                                        .onSurface
                                        .withOpacity(.5),
                                    fontSize: m.width * 0.02,
                                    fontWeight: FontWeight.w400),
                              )
                            : SizedBox(),
                      ],
                    ),
                    value.pageIndex == 1
                        ? SizedBox()
                        : Align(
                            alignment: Alignment.centerRight,
                            child: CustomContainer(
                              borderRadius: 100,
                              // width: m.width * 00.08,
                              // height: 45,
                              padding: EdgeInsets.symmetric(
                                  horizontal: 25, vertical: 8),
                              color: colorScheme(context).secondary,
                              child: Text(
                                'Create Event',
                                style: textTheme(context).bodySmall?.copyWith(
                                    color: colorScheme(context).surface,
                                    fontSize: m.width * 0.02,
                                    fontWeight: FontWeight.w500),
                              ),
                            ),
                          )
                  ],
                ),
              ),
              SizedBox(
                  height: m.height * 0.85,
                  child: PageView(
                    controller: pageController,
                    onPageChanged: (value) {
                      provider.updatePageIndex(value);
                    },
                    children: [
                      SingleChildScrollView(
                        child: Column(
                          children: [
                            SizedBox(
                              height: 10,
                            ),
                            Container(
                              decoration: BoxDecoration(
                                  color: AppColor.appGreyColor.withOpacity(.08),
                                  borderRadius: BorderRadius.vertical(
                                      top: Radius.circular(12))),
                              height: 50,
                              width: m.width,
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 18.0),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      'Event Requests',
                                      style: textTheme(context)
                                          .bodySmall
                                          ?.copyWith(
                                              color: colorScheme(context)
                                                  .onSurface,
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
                              height: m.height * 0.4,
                              width: double.infinity,
                              decoration: BoxDecoration(
                                  border: Border.all(
                                      color: AppColor.appGreyColor
                                          .withOpacity(.08))),
                              child: SingleChildScrollView(
                                scrollDirection: Axis.horizontal,
                                child: SingleChildScrollView(
                                  child: DataTable(
                                      columnSpacing: m.width * 0.05,
                                      columns: [
                                        _buildHeaderCell(
                                          'Name',
                                          m.width * 0.2,
                                          context,
                                          false,
                                        ),
                                        _buildHeaderCell('Address',
                                            width * 0.15, context, false),
                                        _buildHeaderCell('Establishment',
                                            width * 0.12, context, true),
                                        _buildHeaderCell('Time & Date',
                                            width * 0.15, context, true),
                                        _buildHeaderCell(
                                          'Actions',
                                          width * 0.3,
                                          context,
                                          true,
                                        ),
                                      ],
                                      rows: List.generate(
                                          15,
                                          (index) => DataRow(
                                                cells: [
                                                  DataCell(Row(
                                                    children: [
                                                      CircleAvatar(
                                                        radius: 12,
                                                        child: // Use network image if available
                                                            Icon(
                                                          Icons.person,
                                                          size: 15,
                                                        ),
                                                      ),
                                                      SizedBox(
                                                        width: 10,
                                                      ),
                                                      Container(
                                                        width: m.width * 0.14,
                                                        child: Text(
                                                          ' incomingrequests.name,',
                                                          overflow: TextOverflow
                                                              .ellipsis,
                                                          style: textTheme(
                                                                  context)
                                                              .labelMedium
                                                              ?.copyWith(
                                                                  color: colorScheme(
                                                                          context)
                                                                      .onSurface,
                                                                  fontSize:
                                                                      m.width *
                                                                          0.016,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w400),
                                                        ),
                                                      ),
                                                    ],
                                                  )),
                                                  DataCell(Container(
                                                    width: m.width * 0.14,
                                                    child: Text(
                                                      'incomingrequests.name,incomingrequests.name,',
                                                      overflow:
                                                          TextOverflow.ellipsis,
                                                      style: textTheme(context)
                                                          .labelMedium
                                                          ?.copyWith(
                                                              color:
                                                                  colorScheme(
                                                                          context)
                                                                      .onSurface,
                                                              fontSize:
                                                                  m.width *
                                                                      0.016,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w400),
                                                    ),
                                                  )),
                                                  DataCell(
                                                    Center(
                                                      child: Text(
                                                        '06 -03-2021',
                                                        style: textTheme(
                                                                context)
                                                            .labelMedium
                                                            ?.copyWith(
                                                                color: colorScheme(
                                                                        context)
                                                                    .onSurface,
                                                                fontSize:
                                                                    m.width *
                                                                        0.016,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w400),
                                                      ),
                                                    ),
                                                  ),
                                                  DataCell(
                                                    Center(
                                                      child: Text(
                                                        '10:21 PM\n06 -03-2021',
                                                        textAlign:
                                                            TextAlign.center,
                                                        style: textTheme(
                                                                context)
                                                            .labelMedium
                                                            ?.copyWith(
                                                                color: colorScheme(
                                                                        context)
                                                                    .onSurface,
                                                                fontSize:
                                                                    m.width *
                                                                        0.016,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w400),
                                                      ),
                                                    ),
                                                  ),
                                                  DataCell(Row(
                                                    children: [
                                                      CustomContainer(
                                                        onTap: () {},
                                                        color:
                                                            colorScheme(context)
                                                                .surface,
                                                        borderRadius: 100,
                                                        borderColor:
                                                            colorScheme(context)
                                                                .secondary,
                                                        padding: EdgeInsets
                                                            .symmetric(
                                                                horizontal: 20,
                                                                vertical: 5),
                                                        child: Text(
                                                          'Reject',
                                                          style: textTheme(
                                                                  context)
                                                              .bodySmall
                                                              ?.copyWith(
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w600,
                                                                  color: colorScheme(
                                                                          context)
                                                                      .secondary,
                                                                  fontSize: 14),
                                                        ),
                                                      ),
                                                      SizedBox(
                                                        width: 15,
                                                      ),
                                                      CustomContainer(
                                                        onTap: () {},
                                                        color:
                                                            colorScheme(context)
                                                                .secondary,
                                                        borderRadius: 100,
                                                        borderColor:
                                                            colorScheme(context)
                                                                .secondary,
                                                        padding: EdgeInsets
                                                            .symmetric(
                                                                horizontal: 20,
                                                                vertical: 5),
                                                        child: Text(
                                                          'Accept',
                                                          style: textTheme(
                                                                  context)
                                                              .bodySmall
                                                              ?.copyWith(
                                                                  color: colorScheme(
                                                                          context)
                                                                      .surface,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w600,
                                                                  fontSize: 14),
                                                        ),
                                                      ),
                                                    ],
                                                  )),
                                                ],
                                              ))),
                                ),
                              ),
                            ),
                            SizedBox(
                              height: 15,
                            ),
                            Align(
                              alignment: Alignment.centerLeft,
                              child: Text(
                                'All Events',
                                style: textTheme(context).bodyMedium?.copyWith(
                                    color: colorScheme(context).onSurface,
                                    fontWeight: FontWeight.w700,
                                    fontSize: m.width * 0.025),
                              ),
                            ),
                            SizedBox(
                              height: 15,
                            ),
                            Container(
                              decoration: BoxDecoration(
                                  color: AppColor.appGreyColor.withOpacity(.08),
                                  borderRadius: BorderRadius.vertical(
                                      top: Radius.circular(12))),
                              height: 50,
                              width: m.width,
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 18.0),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      'Events',
                                      style: textTheme(context)
                                          .bodySmall
                                          ?.copyWith(
                                              color: colorScheme(context)
                                                  .onSurface,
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
                              height: m.height * 0.4,
                              width: double.infinity,
                              decoration: BoxDecoration(
                                  border: Border.all(
                                      color: AppColor.appGreyColor
                                          .withOpacity(.08))),
                              child: SingleChildScrollView(
                                scrollDirection: Axis.horizontal,
                                child: SingleChildScrollView(
                                  child: DataTable(
                                      columnSpacing: m.width * 0.05,
                                      columns: [
                                        _buildHeaderCell(
                                          'Name',
                                          m.width * 0.2,
                                          context,
                                          false,
                                        ),
                                        _buildHeaderCell('Address',
                                            width * 0.15, context, false),
                                        _buildHeaderCell('Date', width * 0.12,
                                            context, true),
                                        _buildHeaderCell('Time', width * 0.12,
                                            context, true),
                                        _buildHeaderCell('Status', width * 0.12,
                                            context, true),
                                        _buildHeaderCell(
                                          'Actions',
                                          width * 0.12,
                                          context,
                                          true,
                                        ),
                                      ],
                                      rows: List.generate(
                                          15,
                                          (index) => DataRow(
                                                cells: [
                                                  DataCell(Row(
                                                    children: [
                                                      CircleAvatar(
                                                        radius: 12,
                                                        child: // Use network image if available
                                                            Icon(
                                                          Icons.person,
                                                          size: 15,
                                                        ),
                                                      ),
                                                      SizedBox(
                                                        width: 10,
                                                      ),
                                                      SizedBox(
                                                        width: m.width * 0.14,
                                                        child: Text(
                                                          ' incomingrequests.name,',
                                                          overflow: TextOverflow
                                                              .ellipsis,
                                                          style: textTheme(
                                                                  context)
                                                              .labelMedium
                                                              ?.copyWith(
                                                                  color: colorScheme(
                                                                          context)
                                                                      .onSurface,
                                                                  fontSize:
                                                                      m.width *
                                                                          0.015,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w400),
                                                        ),
                                                      ),
                                                    ],
                                                  )),
                                                  DataCell(SizedBox(
                                                    width: m.width * 0.14,
                                                    child: Text(
                                                      'incomingrequests.name,incomingrequests.name,',
                                                      overflow:
                                                          TextOverflow.ellipsis,
                                                      style: textTheme(context)
                                                          .labelMedium
                                                          ?.copyWith(
                                                              color:
                                                                  colorScheme(
                                                                          context)
                                                                      .onSurface,
                                                              fontSize:
                                                                  m.width *
                                                                      0.015,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w400),
                                                    ),
                                                  )),
                                                  DataCell(
                                                    Center(
                                                      child: Text(
                                                        '06 -03-2021',
                                                        style: textTheme(
                                                                context)
                                                            .labelMedium
                                                            ?.copyWith(
                                                                color: colorScheme(
                                                                        context)
                                                                    .onSurface,
                                                                fontSize:
                                                                    m.width *
                                                                        0.015,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w400),
                                                      ),
                                                    ),
                                                  ),
                                                  DataCell(
                                                    Center(
                                                      child: Text(
                                                        '10:21 PM',
                                                        style: textTheme(
                                                                context)
                                                            .labelMedium
                                                            ?.copyWith(
                                                                color: colorScheme(
                                                                        context)
                                                                    .onSurface,
                                                                fontSize:
                                                                    m.width *
                                                                        0.015,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w400),
                                                      ),
                                                    ),
                                                  ),
                                                  DataCell(
                                                    Center(
                                                      child: Text(
                                                        'Active',
                                                        style: textTheme(
                                                                context)
                                                            .labelMedium
                                                            ?.copyWith(
                                                                color: colorScheme(
                                                                        context)
                                                                    .onSurface,
                                                                fontSize:
                                                                    m.width *
                                                                        0.015,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w400),
                                                      ),
                                                    ),
                                                  ),
                                                  DataCell(Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .center,
                                                    children: [
                                                      SvgPicture.asset(
                                                        AppIcons.editIcon,
                                                        height: 13,
                                                        color:
                                                            colorScheme(context)
                                                                .onSurface,
                                                      ),
                                                      SizedBox(
                                                        width: 20,
                                                      ),
                                                      SvgPicture.asset(
                                                        AppIcons.deleteIcon1,
                                                        color:
                                                            colorScheme(context)
                                                                .onSurface,
                                                        height: 15,
                                                      ),
                                                      SizedBox(
                                                        width: 20,
                                                      ),
                                                      Icon(
                                                        Icons
                                                            .visibility_outlined,
                                                        size: 18,
                                                      )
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
                      MangaeCategoryMobileLayout()
                    ],
                  )),
              SizedBox(
                height: 50,
              )
            ],
          ),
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
      label: Container(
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
