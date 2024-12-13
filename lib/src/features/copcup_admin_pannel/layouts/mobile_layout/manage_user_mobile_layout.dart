import 'package:flutter/material.dart';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/app_images.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_container.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/dashboard/provider/admin_dashboard_controller.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';
import 'package:flutter_application_copcup/src/common/constants/app_colors.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/layouts/model/manage_user_model.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/layouts/provider/manage_user_provider.dart';

class ManageUserMobileLayout extends StatelessWidget {
  const ManageUserMobileLayout({super.key});

  @override
  Widget build(BuildContext context) {
    var m = MediaQuery.of(context).size;
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    const rowHeight = 50.0;

    return Container(
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15.0),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Manage User',
                          style: textTheme(context).bodyMedium?.copyWith(
                              color: colorScheme(context).onSurface,
                              fontSize: m.width * 0.035,
                              fontWeight: FontWeight.w600),
                        ),
                        Text(
                          'Administer and oversee user accounts and privileges within the platform.',
                          style: textTheme(context).bodyMedium?.copyWith(
                              color: colorScheme(context)
                                  .onSurface
                                  .withOpacity(.5),
                              fontSize: m.width * 0.025,
                              fontWeight: FontWeight.w400),
                        ),
                      ],
                    ),
                  ),
                  Align(
                    alignment: Alignment.centerRight,
                    child: CustomContainer(
                      borderRadius: 100,
                      // width: m.width * 00.08,
                      // height: 45,
                      padding:
                          EdgeInsets.symmetric(horizontal: 35, vertical: 8),
                      color: colorScheme(context).secondary,
                      child: Text(
                        'Add User',
                        style: textTheme(context).bodySmall?.copyWith(
                            color: colorScheme(context).surface,
                            fontSize: m.width * 0.025,
                            fontWeight: FontWeight.w500),
                      ),
                    ),
                  )
                ],
              ),
              SizedBox(
                height: 10,
              ),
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
                        'Users',
                        style: textTheme(context).bodySmall?.copyWith(
                            color: colorScheme(context).onSurface,
                            fontSize: m.width * 0.035,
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
                height: m.height * 0.3,
                decoration: BoxDecoration(
                  border: Border.all(
                    color: colorScheme(context).onSurface.withOpacity(.06),
                  ),
                  borderRadius:
                      BorderRadius.vertical(bottom: Radius.circular(12)),
                ),
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: SingleChildScrollView(
                    scrollDirection: Axis.vertical, // Vertical scrolling
                    child: Consumer<ManageUserController>(
                      builder: (context, value, child) => DataTable(
                        headingRowColor: WidgetStateProperty.all(
                            colorScheme(context).surface),
                        headingRowHeight: 40,
                        dataRowHeight: rowHeight,
                        columnSpacing: 0,
                        columns: [
                          _buildHeaderCell(
                              'Name', m.width * 0.32, context, false),
                          _buildHeaderCell(
                              'Level', width * 0.2, context, false),
                          _buildHeaderCell('Account Created Data', width * 0.33,
                              context, false),
                          _buildHeaderCell(
                              'Role Created Data', width * 0.2, context, false),
                          _buildHeaderCell(
                              'Action', width * 0.2, context, false),
                        ],
                        rows: manageuserList.map((list) {
                          int index = manageuserList.indexOf(list);
                          return DataRow(
                            cells: [
                              DataCell(Row(
                                children: [
                                  CircleAvatar(
                                      radius: 15,
                                      child: Image.asset(list.image)),
                                  SizedBox(width: 5),
                                  SizedBox(
                                    width: m.width * 0.22,
                                    child: Text(
                                      list.name,
                                      style: textTheme(context)
                                          .labelMedium
                                          ?.copyWith(
                                            color:
                                                colorScheme(context).onSurface,
                                            fontSize: 12,
                                            fontWeight: FontWeight.w400,
                                          ),
                                    ),
                                  ),
                                ],
                              )),
                              DataCell(Text(
                                list.level,
                                style: textTheme(context).labelMedium?.copyWith(
                                      color: colorScheme(context).onSurface,
                                      fontSize: 10,
                                      fontWeight: FontWeight.w400,
                                    ),
                              )),
                              DataCell(Text(
                                list.accountCreated,
                                style: textTheme(context).labelMedium?.copyWith(
                                      color: colorScheme(context).onSurface,
                                      fontSize: 10,
                                      fontWeight: FontWeight.w400,
                                    ),
                              )),
                              DataCell(Text(
                                list.roleCreated,
                                style: textTheme(context).labelMedium?.copyWith(
                                      color: colorScheme(context).onSurface,
                                      fontSize: 10,
                                      fontWeight: FontWeight.w400,
                                    ),
                              )),
                              DataCell(Row(
                                children: [
                                  SvgPicture.asset(AppIcons.adminEditIcon,
                                      height: 15,
                                      color: colorScheme(context).onSurface),
                                  SizedBox(width: 15),
                                  InkWell(
                                    onTap: () {
                                      value.removeListIndex(
                                          manageuserList, index);
                                      log('message');
                                    },
                                    child: SvgPicture.asset(
                                      AppIcons.adminDeleteIcon,
                                      height: 15,
                                      color: colorScheme(context)
                                          .onSurface
                                          .withOpacity(.5),
                                    ),
                                  ),
                                ],
                              )),
                            ],
                          );
                        }).toList(),
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(
                height: 10,
              ),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Incoming  Account Requests',
                  style: textTheme(context).bodyMedium?.copyWith(
                      color: colorScheme(context).onSurface,
                      fontWeight: FontWeight.w700,
                      fontSize: m.width * 0.035),
                ),
              ),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Review and process incoming account creation demands',
                  style: textTheme(context).bodyMedium?.copyWith(
                      color: colorScheme(context).onSurface.withOpacity(.5),
                      fontWeight: FontWeight.w400,
                      fontSize: m.width * 0.025),
                ),
              ),
              SizedBox(
                height: 15,
              ),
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
                        'Account Requests',
                        style: textTheme(context).bodySmall?.copyWith(
                            color: colorScheme(context).onSurface,
                            fontSize: m.width * 0.035,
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
                height: m.height * 0.35,
                decoration: BoxDecoration(
                    border: Border.all(
                      color: colorScheme(context).onSurface.withOpacity(.06),
                    ),
                    borderRadius:
                        BorderRadius.vertical(bottom: Radius.circular(12))),
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: SingleChildScrollView(
                    scrollDirection: Axis.vertical,
                    child: DataTable(
                      headingRowColor: WidgetStateProperty.all(
                        colorScheme(context).surface,
                      ),
                      headingRowHeight: 40,
                      dataRowHeight: rowHeight,
                      columnSpacing: 0,
                      columns: [
                        _buildHeaderCell(
                            'Name', m.width * 0.35, context, false),
                        _buildHeaderCell(
                            'Establishment', width * 0.3, context, false),
                        _buildHeaderCell('Account Created Data', width * 0.3,
                            context, false),
                        _buildHeaderCell('Action', width * 0.45, context, true),
                      ],
                      rows: manageuserList.map((list) {
                        int index = manageuserList.indexOf(list);
                        return DataRow(
                          cells: [
                            DataCell(Row(
                              children: [
                                CircleAvatar(
                                    radius: 15, child: Image.asset(list.image)),
                                SizedBox(
                                  width: 10,
                                ),
                                SizedBox(
                                  width: m.width * 0.22,
                                  child: Text(
                                    list.name,
                                    style: textTheme(context)
                                        .labelMedium
                                        ?.copyWith(
                                            color:
                                                colorScheme(context).onSurface,
                                            fontSize: 12,
                                            fontWeight: FontWeight.w400),
                                  ),
                                ),
                              ],
                            )),
                            DataCell(Text(
                              'XYZCompany',
                              style: textTheme(context).labelMedium?.copyWith(
                                  color: colorScheme(context).onSurface,
                                  fontSize: 10,
                                  fontWeight: FontWeight.w400),
                            )),
                            DataCell(
                              Text(
                                list.accountCreated,
                                style: textTheme(context).labelMedium?.copyWith(
                                    color: colorScheme(context).onSurface,
                                    fontSize: 10,
                                    fontWeight: FontWeight.w400),
                              ),
                            ),
                            DataCell(Row(
                              children: [
                                CustomContainer(
                                  color: colorScheme(context).surface,
                                  borderRadius: 100,
                                  borderColor: colorScheme(context).secondary,
                                  padding: EdgeInsets.symmetric(
                                      horizontal: 20, vertical: 5),
                                  child: Text(
                                    'Reject',
                                    style: textTheme(context)
                                        .bodySmall
                                        ?.copyWith(
                                            fontWeight: FontWeight.w600,
                                            color:
                                                colorScheme(context).secondary,
                                            fontSize: 14),
                                  ),
                                ),
                                SizedBox(
                                  width: 15,
                                ),
                                CustomContainer(
                                  color: colorScheme(context).secondary,
                                  borderRadius: 100,
                                  borderColor: colorScheme(context).secondary,
                                  padding: EdgeInsets.symmetric(
                                      horizontal: 20, vertical: 5),
                                  child: Text(
                                    'Accept',
                                    style: textTheme(context)
                                        .bodySmall
                                        ?.copyWith(
                                            color: colorScheme(context).surface,
                                            fontWeight: FontWeight.w600,
                                            fontSize: 14),
                                  ),
                                ),
                              ],
                            )),
                          ],
                        );
                      }).toList(),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  DataColumn _buildHeaderCell(
      String title, double width, context, bool isCenter) {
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
                      fontSize: 12),
                ),
              )
            : Text(
                title,
                style: textTheme(context).labelMedium?.copyWith(
                    color: colorScheme(context).onSurface,
                    fontWeight: FontWeight.w600,
                    fontSize: 12),
              ),
      ),
    );
  }
}
