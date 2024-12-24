import 'dart:developer';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/app_colors.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_container.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/user_management/controller/user_manage_controller.dart';

import 'package:provider/provider.dart';

class ContactUsTabletLayoutPage extends StatefulWidget {
  const ContactUsTabletLayoutPage({super.key});

  @override
  State<ContactUsTabletLayoutPage> createState() =>
      ContactUsTabletLayoutPageState();
}

class ContactUsTabletLayoutPageState extends State<ContactUsTabletLayoutPage> {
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

  final UserManageController userManageController = UserManageController();

  bool imageAvailable = false;
  late Uint8List imageFile;

  final _formkey = GlobalKey<FormState>();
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
                        'Contact Us',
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
                height: m.height * 0.8,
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
                    child: Consumer<UserManageController>(
                        // Listen to controller changes
                        builder: (context, controller, child) {
                      if (controller.isSupportMessageLoading) {
                        // Show loading spinner if data is loading
                        return Center(child: CircularProgressIndicator());
                      }

                      if (controller.supportMessage.isEmpty) {
                        // Show a message if no users are available
                        return Center(child: Text("No Message found."));
                      }

                      return DataTable(
                        headingRowColor: WidgetStateProperty.all(
                          colorScheme(context).surface,
                        ),
                        headingRowHeight: 40,
                        dataRowHeight: rowHeight,
                        columnSpacing: 0,
                        columns: [
                          _buildHeaderCell('ID', m.width * 0.1, context, false),
                          _buildHeaderCell(
                              'Name', width * 0.13, context, false),
                          _buildHeaderCell(
                              'Email', width * 0.1, context, false),
                          _buildHeaderCell(
                              'Message', width * 0.15, context, false),
                          _buildHeaderCell(
                              'Action', width * 0.1, context, false),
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
                                            color:
                                                colorScheme(context).onSurface,
                                            fontSize: m.width * 0.012,
                                            fontWeight: FontWeight.w400),
                                  ),
                                ],
                              )),
                              DataCell(Text(
                                messages.name,
                                style: textTheme(context).labelMedium?.copyWith(
                                    color: colorScheme(context).onSurface,
                                    fontSize: m.width * 0.012,
                                    fontWeight: FontWeight.w400),
                              )),
                              DataCell(
                                Text(
                                  messages.email,
                                  style: textTheme(context)
                                      .labelMedium
                                      ?.copyWith(
                                          color: colorScheme(context).onSurface,
                                          fontSize: m.width * 0.012,
                                          fontWeight: FontWeight.w400),
                                ),
                              ),
                              DataCell(Text(
                                messages.message,
                                style: textTheme(context).labelMedium?.copyWith(
                                    color: colorScheme(context).onSurface,
                                    fontSize: m.width * 0.012,
                                    fontWeight: FontWeight.w400),
                              )),
                              DataCell(Row(
                                mainAxisAlignment: MainAxisAlignment.center,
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
                                              fontSize: m.width * 0.012),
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
                                              fontSize: m.width * 0.012),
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
