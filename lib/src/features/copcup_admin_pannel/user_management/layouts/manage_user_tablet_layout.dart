import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/app_colors.dart';
import 'package:flutter_application_copcup/src/common/constants/app_images.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_container.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/model/manage_user_model.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/user_management/provider/manage_user_provider.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';

class ManageUserTabletLayout extends StatelessWidget {
  const ManageUserTabletLayout({super.key});

  @override
  Widget build(BuildContext context) {
    var m = MediaQuery.of(context).size;
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    const rowHeight = 50.0;

    return Expanded(
      child: Padding(
        padding: const EdgeInsets.only(left: 8.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Manage User ',
                        style: textTheme(context).bodyMedium?.copyWith(
                            color: colorScheme(context).onSurface,
                            fontSize: m.width * 0.02,
                            fontWeight: FontWeight.w600),
                      ),
                      Text(
                        'Administer and oversee user accounts and privileges within the platform.',
                        style: textTheme(context).bodyMedium?.copyWith(
                            color:
                                colorScheme(context).onSurface.withOpacity(.5),
                            fontSize: m.width * 0.012,
                            fontWeight: FontWeight.w400),
                      ),
                    ],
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
                            fontSize: m.width * 0.015,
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
                            fontSize: m.width * 0.017,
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
                    child: Consumer<ManageUserController>(
                      builder: (context, value, child) => DataTable(
                        headingRowColor: WidgetStateProperty.all(
                          colorScheme(context).surface,
                        ),
                        headingRowHeight: 40,
                        dataRowHeight: rowHeight,
                        columnSpacing: 0,
                        columns: [
                          _buildHeaderCell(
                              'Name', m.width * 0.18, context, false),
                          _buildHeaderCell(
                              'Level', width * 0.13, context, false),
                          _buildHeaderCell('Account Created Data', width * 0.17,
                              context, false),
                          _buildHeaderCell('Role Created Data', width * 0.15,
                              context, false),
                          _buildHeaderCell(
                              'Action', width * 0.1, context, false),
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
                                  SizedBox(
                                    width: 10,
                                  ),
                                  SizedBox(
                                    width: m.width * 0.12,
                                    child: Text(
                                      list.name,
                                      style: textTheme(context)
                                          .labelMedium
                                          ?.copyWith(
                                              color: colorScheme(context)
                                                  .onSurface,
                                              fontSize: m.width * 0.012,
                                              fontWeight: FontWeight.w400),
                                    ),
                                  ),
                                ],
                              )),
                              DataCell(Text(
                                list.level,
                                style: textTheme(context).labelMedium?.copyWith(
                                    color: colorScheme(context).onSurface,
                                    fontSize: m.width * 0.012,
                                    fontWeight: FontWeight.w400),
                              )),
                              DataCell(
                                Text(
                                  list.accountCreated,
                                  style: textTheme(context)
                                      .labelMedium
                                      ?.copyWith(
                                          color: colorScheme(context).onSurface,
                                          fontSize: m.width * 0.012,
                                          fontWeight: FontWeight.w400),
                                ),
                              ),
                              DataCell(Text(
                                list.roleCreated,
                                style: textTheme(context).labelMedium?.copyWith(
                                    color: colorScheme(context).onSurface,
                                    fontSize: m.width * 0.012,
                                    fontWeight: FontWeight.w400),
                              )),
                              DataCell(Row(
                                children: [
                                  SvgPicture.asset(
                                    AppIcons.adminEditIcon,
                                    height: m.width * 0.015,
                                    color: colorScheme(context).onSurface,
                                  ),
                                  SizedBox(
                                    width: m.width * 0.012,
                                  ),
                                  InkWell(
                                      onTap: () {
                                        value.removeListIndex(
                                            manageuserList, index);
                                        log('message');
                                      },
                                      child: SvgPicture.asset(
                                        AppIcons.adminDeleteIcon,
                                        height: m.width * 0.015,
                                        color: colorScheme(context)
                                            .onSurface
                                            .withOpacity(.5),
                                      )),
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
                      fontSize: m.width * 0.017),
                ),
              ),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Review and process incoming account creation demands',
                  style: textTheme(context).bodyMedium?.copyWith(
                      color: colorScheme(context).onSurface.withOpacity(.5),
                      fontWeight: FontWeight.w400,
                      fontSize: m.width * 0.012),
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
                            fontSize: m.width * 0.017,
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
                        _buildHeaderCell('Name', m.width * 0.2, context, false),
                        _buildHeaderCell(
                            'Establishment', width * 0.15, context, false),
                        _buildHeaderCell('Account Created Data', width * 0.15,
                            context, false),
                        _buildHeaderCell('Action', width * 0.23, context, true),
                        DataColumn(
                            label: SizedBox(
                          width: m.width * 0.1,
                        ))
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
                                  width: m.width * 0.15,
                                  child: Text(
                                    list.name,
                                    style: textTheme(context)
                                        .labelMedium
                                        ?.copyWith(
                                            color:
                                                colorScheme(context).onSurface,
                                            fontSize: m.width * 0.012,
                                            fontWeight: FontWeight.w400),
                                  ),
                                ),
                              ],
                            )),
                            DataCell(Text(
                              'XYZCompany',
                              style: textTheme(context).labelMedium?.copyWith(
                                  color: colorScheme(context).onSurface,
                                  fontSize: m.width * 0.012,
                                  fontWeight: FontWeight.w400),
                            )),
                            DataCell(
                              Text(
                                list.accountCreated,
                                style: textTheme(context).labelMedium?.copyWith(
                                    color: colorScheme(context).onSurface,
                                    fontSize: m.width * 0.012,
                                    fontWeight: FontWeight.w400),
                              ),
                            ),
                            DataCell(Row(
                              mainAxisAlignment: MainAxisAlignment.center,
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
                                            fontSize: m.width * 0.012),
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
                                            fontSize: m.width * 0.012),
                                  ),
                                ),
                              ],
                            )),
                            DataCell(SizedBox())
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
                      fontSize: m.width * 0.013),
                ),
              )
            : Text(
                title,
                style: textTheme(context).labelMedium?.copyWith(
                    color: colorScheme(context).onSurface,
                    fontWeight: FontWeight.w600,
                    fontSize: m.width * 0.013),
              ),
      ),
    );
  }
}
