import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'dart:developer';

import 'package:flutter_application_copcup/src/common/constants/app_images.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_container.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_textfield.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/user_management/controller/user_manage_controller.dart';
import 'package:flutter_svg/svg.dart';
import 'package:image_picker_web/image_picker_web.dart';
import 'package:provider/provider.dart';
import 'package:flutter_application_copcup/src/common/constants/app_colors.dart';

class ContactUsMobileLayoutPage extends StatefulWidget {
  const ContactUsMobileLayoutPage({super.key});

  @override
  State<ContactUsMobileLayoutPage> createState() =>
      ContactUsMobileLayoutPageState();
}

class ContactUsMobileLayoutPageState extends State<ContactUsMobileLayoutPage> {
  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      getAllUserMessages();
    });

    super.initState();
  }

  getAllUserMessages() async {
    final provider = Provider.of<UserManageController>(context, listen: false);
    await provider.getSupportMessages();
    print(provider.supportMessage);
    log('Length${provider.supportMessage}');
  }

  final _formkey = GlobalKey<FormState>();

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
        child: Column(children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Contact Us',
                      style: textTheme(context).bodyMedium?.copyWith(
                          color: colorScheme(context).onSurface,
                          fontSize: m.width * 0.035,
                          fontWeight: FontWeight.w600),
                    ),
                    Text(
                      'Administer and oversee user accounts and privileges within the platform.',
                      style: textTheme(context).bodyMedium?.copyWith(
                          color: colorScheme(context).onSurface.withOpacity(.5),
                          fontSize: m.width * 0.025,
                          fontWeight: FontWeight.w400),
                    ),
                  ],
                ),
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
                height: m.height * 0.8,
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
                    child: Consumer<UserManageController>(
                        // Listen to controller changes
                        builder: (context, controller, child) {
                      if (controller.isSupportMessageLoading) {
                        // Show loading spinner if data is loading
                        return Center(child: CircularProgressIndicator());
                      }

                      if (controller.allUsersList.isEmpty) {
                        // Show a message if no users are available
                        return Center(child: Text("No Message found."));
                      }

                      return DataTable(
                        headingRowColor: WidgetStateProperty.all(
                            colorScheme(context).surface),
                        headingRowHeight: 40,
                        dataRowHeight: rowHeight,
                        columnSpacing: 0,
                        columns: [
                          _buildHeaderCell('ID', m.width * 0.1, context, false),
                          _buildHeaderCell('Name', width * 0.1, context, false),
                          _buildHeaderCell(
                              'Email', width * 0.1, context, false),
                          _buildHeaderCell(
                              'Message', width * 0.25, context, false),
                          _buildHeaderCell(
                              'Action', width * 0.2, context, false),
                        ],
                        rows: controller.supportMessage.map((messages) {
                          return DataRow(
                            cells: [
                              DataCell(Row(
                                children: [
                                  Text(
                                    messages.id.toString(),
                                    style: textTheme(context)
                                        .labelMedium
                                        ?.copyWith(
                                          color: colorScheme(context).onSurface,
                                          fontSize: 12,
                                          fontWeight: FontWeight.w400,
                                        ),
                                  ),
                                ],
                              )),
                              DataCell(
                                Text(
                                  messages.name,
                                  style: textTheme(context)
                                      .labelMedium
                                      ?.copyWith(
                                        color: colorScheme(context).onSurface,
                                        fontSize: 14,
                                        fontWeight: FontWeight.w400,
                                      ),
                                ),
                              ),
                              DataCell(Text(
                                messages.email,
                                style: textTheme(context).labelMedium?.copyWith(
                                      color: colorScheme(context).onSurface,
                                      fontSize: 10,
                                      fontWeight: FontWeight.w400,
                                    ),
                              )),
                              DataCell(Text(
                                messages.message,
                                style: textTheme(context).labelMedium?.copyWith(
                                      color: colorScheme(context).onSurface,
                                      fontSize: 10,
                                      fontWeight: FontWeight.w400,
                                    ),
                              )),
                              DataCell(Row(
                                children: [
                                  CustomContainer(
                                    onTap: () {},
                                    color: colorScheme(context).surface,
                                    borderRadius: 100,
                                    borderColor: colorScheme(context).secondary,
                                    padding: EdgeInsets.symmetric(
                                        horizontal: 20, vertical: 5),
                                    child: Text(
                                      'Delete',
                                      style: textTheme(context)
                                          .bodySmall
                                          ?.copyWith(
                                              fontWeight: FontWeight.w600,
                                              color: colorScheme(context)
                                                  .secondary,
                                              fontSize: 14),
                                    ),
                                  ),
                                  SizedBox(
                                    width: 15,
                                  ),
                                  CustomContainer(
                                    onTap: () {},
                                    color: colorScheme(context).secondary,
                                    borderRadius: 100,
                                    borderColor: colorScheme(context).secondary,
                                    padding: EdgeInsets.symmetric(
                                        horizontal: 20, vertical: 5),
                                    child: Text(
                                      'Reply',
                                      style: textTheme(context)
                                          .bodySmall
                                          ?.copyWith(
                                              color:
                                                  colorScheme(context).surface,
                                              fontWeight: FontWeight.w600,
                                              fontSize: 14),
                                    ),
                                  ),
                                ],
                              )),
                            ],
                          );
                        }).toList(),
                      );
                    }),
                  ),
                ),
              ),
              SizedBox(
                height: 10,
              ),
            ],
          ),
        ]),
      ),
    ));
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
