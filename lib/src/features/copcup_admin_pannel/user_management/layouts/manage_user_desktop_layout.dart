import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/app_colors.dart';
import 'package:flutter_application_copcup/src/common/constants/app_images.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_container.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/model/manage_user_model.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/user_management/user_manage_controller/user_manage_controller.dart';
import 'package:flutter_svg/svg.dart';
import 'package:provider/provider.dart';

class ManageUserDesktopLayoutPage extends StatefulWidget {
  const ManageUserDesktopLayoutPage({super.key});

  @override
  State<ManageUserDesktopLayoutPage> createState() =>
      _ManageUserDesktopLayoutPageState();
}

class _ManageUserDesktopLayoutPageState
    extends State<ManageUserDesktopLayoutPage> {
  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      getAllUsers();
      getAllincomingRequests();
    });

    super.initState();
  }

  getAllUsers() async {
    final provider = Provider.of<UserManageController>(context, listen: false);
    await provider.getAllUsers();
    print(provider.allUsersList);
    log('Length${provider.allUsersList}');
  }

  getAllincomingRequests() async {
    final provider = Provider.of<UserManageController>(context, listen: false);
    await provider.getAllIncomingRequest();
    print(provider.allIncomingRequest);
    log('Length${provider.allIncomingRequest}');
  }

  final UserManageController userManageController = UserManageController();
  @override
  Widget build(BuildContext context) {
    var m = MediaQuery.of(context).size;
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    const rowHeight = 50.0;

    return Container(
      width: m.width * 0.81,
      margin: EdgeInsets.only(right: 15),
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
                      'Manage User',
                      style: textTheme(context).bodyMedium?.copyWith(
                          color: colorScheme(context).onSurface,
                          fontSize: m.width * 0.012,
                          fontWeight: FontWeight.w600),
                    ),
                    Text(
                      'Administer and oversee user accounts and privileges within the platform.',
                      style: textTheme(context).bodyMedium?.copyWith(
                          color: colorScheme(context).onSurface.withOpacity(.5),
                          fontSize: m.width * 0.008,
                          fontWeight: FontWeight.w400),
                    ),
                  ],
                ),
                Align(
                  alignment: Alignment.centerRight,
                  child: CustomContainer(
                    onTap: () {},

                    borderRadius: 100,
                    // width: m.width * 00.08,
                    // height: 45,
                    padding: EdgeInsets.symmetric(horizontal: 35, vertical: 8),
                    color: colorScheme(context).secondary,
                    child: Text(
                      'Add User',
                      style: textTheme(context).bodySmall?.copyWith(
                          color: colorScheme(context).surface,
                          fontSize: m.width * 0.01,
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
                          fontSize: m.width * 0.009,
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
                    BorderRadius.vertical(bottom: Radius.circular(12)),
              ),
              child: SingleChildScrollView(
                child: Consumer<UserManageController>(
                  // Listen to controller changes
                  builder: (context, controller, child) {
                    if (controller.isAllUsersLoading) {
                      // Show loading spinner if data is loading
                      return Center(child: CircularProgressIndicator());
                    }

                    if (controller.allUsersList.isEmpty) {
                      // Show a message if no users are available
                      return Center(child: Text("No users found."));
                    }

                    return DataTable(
                      headingRowColor: WidgetStateProperty.all(
                        colorScheme(context).surface,
                      ),
                      headingRowHeight: 40,
                      dataRowHeight: rowHeight,
                      columnSpacing: 0,
                      columns: [
                        _buildHeaderCell('Name', m.width * 0.3, context, false),
                        _buildHeaderCell('Level', width * 0.1, context, false),
                        _buildHeaderCell('Account Created Date', width * 0.2,
                            context, false),
                        _buildHeaderCell(
                            'Role Created Date', width * 0.1, context, false),
                        _buildHeaderCell('Action', width * 0.1, context, false),
                        DataColumn(
                          label: IconButton(
                            icon: Icon(
                              Icons.more_horiz,
                              color: colorScheme(context).outlineVariant,
                            ),
                            onPressed: () {},
                          ),
                        ),
                      ],
                      rows: controller.allUsersList.map((user) {
                        return DataRow(
                          cells: [
                            DataCell(Row(
                              children: [
                                CircleAvatar(
                                  radius: 15,
                                  // Add a placeholder or actual image here if available
                                  child: user.image != null
                                      ? Image.network(user
                                          .image!) // Use network image if available
                                      : Icon(Icons.person),
                                ),
                                SizedBox(width: 10),
                                Text(
                                  user.name,
                                  style: textTheme(context)
                                      .labelMedium
                                      ?.copyWith(
                                        color: colorScheme(context).onSurface,
                                        fontSize: 14,
                                        fontWeight: FontWeight.w400,
                                      ),
                                ),
                              ],
                            )),
                            DataCell(Text(
                              user.roles.join(
                                  ', '), // Assuming roles are listed like 'admin', 'user'
                              style: textTheme(context).labelMedium?.copyWith(
                                    color: colorScheme(context).onSurface,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400,
                                  ),
                            )),
                            DataCell(Text(
                              user.userCreatedAt ??
                                  'N/A', // Account created date
                              style: textTheme(context).labelMedium?.copyWith(
                                    color: colorScheme(context).onSurface,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400,
                                  ),
                            )),
                            DataCell(Text(
                              user.rolesCreated.isNotEmpty
                                  ? user.rolesCreated.join(', ')
                                  : 'N/A', // Role created date(s)
                              style: textTheme(context).labelMedium?.copyWith(
                                    color: colorScheme(context).onSurface,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400,
                                  ),
                            )),
                            DataCell(Row(
                              children: [
                                SvgPicture.asset(
                                  AppIcons.adminEditIcon,
                                  height: 17,
                                  color: colorScheme(context).onSurface,
                                ),
                                SizedBox(width: 15),
                                InkWell(
                                  onTap: () {
                                    // Handle delete or action on user
                                    log('Deleting user with ID: ${user.id}');
                                  },
                                  child: SvgPicture.asset(
                                    AppIcons.adminDeleteIcon,
                                    height: 17,
                                    color: colorScheme(context)
                                        .onSurface
                                        .withOpacity(.5),
                                  ),
                                ),
                              ],
                            )),
                            DataCell(Center(child: SizedBox())),
                          ],
                        );
                      }).toList(),
                    );
                  },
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
                    fontSize: m.width * 0.012),
              ),
            ),
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Review and process incoming account creation demands',
                style: textTheme(context).bodyMedium?.copyWith(
                    color: colorScheme(context).onSurface.withOpacity(.5),
                    fontWeight: FontWeight.w400,
                    fontSize: m.width * 0.008),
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
                          fontSize: m.width * 0.009,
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
              child: Consumer<UserManageController>(
                  // Listen to controller changes
                  builder: (context, controller, child) {
                if (controller.isAllIncomingRequestLoading) {
                  // Show loading spinner if data is loading
                  return Center(child: CircularProgressIndicator());
                }

                if (controller.allIncomingRequest.isEmpty) {
                  // Show a message if no users are available
                  return Center(child: Text("No icoming requests found."));
                }

                return SingleChildScrollView(
                  child: DataTable(
                    headingRowColor: WidgetStateProperty.all(
                      colorScheme(context).surface,
                    ),
                    headingRowHeight: 40,
                    dataRowHeight: rowHeight,
                    columnSpacing: 0,
                    columns: [
                      _buildHeaderCell('Name', m.width * 0.3, context, false),
                      _buildHeaderCell(
                          'Establishment', width * 0.2, context, false),
                      _buildHeaderCell(
                          'Account Created Data', width * 0.15, context, false),
                      _buildHeaderCell('Action', width * 0.1, context, true),
                      DataColumn(
                          label: SizedBox(
                        width: m.width * 0.1,
                      ))
                    ],
                    rows: controller.allIncomingRequest.map((incomingrequests) {
                      return DataRow(
                        cells: [
                          DataCell(Row(
                            children: [
                              CircleAvatar(
                                radius: 15,
                                child: incomingrequests.image != null
                                    ? Image.network(incomingrequests
                                        .image!) // Use network image if available
                                    : Icon(Icons.person),
                              ),
                              SizedBox(
                                width: 10,
                              ),
                              Text(
                                incomingrequests.name,
                                style: textTheme(context).labelMedium?.copyWith(
                                    color: colorScheme(context).onSurface,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400),
                              ),
                            ],
                          )),
                          DataCell(Text(
                            'XYZCompany',
                            style: textTheme(context).labelMedium?.copyWith(
                                color: colorScheme(context).onSurface,
                                fontSize: 14,
                                fontWeight: FontWeight.w400),
                          )),
                          DataCell(
                            Text(
                              incomingrequests.userCreatedAt ?? 'N/A',
                              style: textTheme(context).labelMedium?.copyWith(
                                  color: colorScheme(context).onSurface,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w400),
                            ),
                          ),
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
                                  'Reject',
                                  style: textTheme(context).bodySmall?.copyWith(
                                      fontWeight: FontWeight.w600,
                                      color: colorScheme(context).secondary,
                                      fontSize: 14),
                                ),
                              ),
                              SizedBox(
                                width: 15,
                              ),
                              CustomContainer(
                                onTap: () {
                                  userManageController
                                      .approveProfessionalrequests(
                                          context: context, id: 'jsi');
                                },
                                color: colorScheme(context).secondary,
                                borderRadius: 100,
                                borderColor: colorScheme(context).secondary,
                                padding: EdgeInsets.symmetric(
                                    horizontal: 20, vertical: 5),
                                child: Text(
                                  'Accept',
                                  style: textTheme(context).bodySmall?.copyWith(
                                      color: colorScheme(context).surface,
                                      fontWeight: FontWeight.w600,
                                      fontSize: 14),
                                ),
                              ),
                            ],
                          )),
                          DataCell(SizedBox())
                        ],
                      );
                    }).toList(),
                  ),
                );
              }),
            ),
          ],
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
                      fontSize: 14),
                ),
              )
            : Text(
                title,
                style: textTheme(context).labelMedium?.copyWith(
                    color: colorScheme(context).onSurface,
                    fontWeight: FontWeight.w600,
                    fontSize: 14),
              ),
      ),
    );
  }
}
