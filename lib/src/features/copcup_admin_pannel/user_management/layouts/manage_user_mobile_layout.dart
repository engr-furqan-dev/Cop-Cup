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

class ManageUserMobileLayout extends StatefulWidget {
  const ManageUserMobileLayout({super.key});

  @override
  State<ManageUserMobileLayout> createState() => _ManageUserMobileLayoutState();
}

class _ManageUserMobileLayoutState extends State<ManageUserMobileLayout> {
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

  TextEditingController passwordctrl = TextEditingController();

  TextEditingController nameCtrl = TextEditingController();

  TextEditingController emailCtrl = TextEditingController();

  TextEditingController phoneNumberCtrl = TextEditingController();
  bool imageAvailable = false;
  late Uint8List imageFile;
  final UserManageController userManageController = UserManageController();
  final name = TextEditingController();
  final surname = TextEditingController();
  final contactnumber = TextEditingController();
  final password = TextEditingController();
  final email = TextEditingController();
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
                      onTap: () {
                        showDialog(
                          context: context,
                          barrierDismissible: true,
                          builder: (context) => GestureDetector(
                            onTap: () {
                              // Close the dialog when tapping outside of it
                              Navigator.of(context).pop();
                            },
                            child: Center(
                              child: Dialog(
                                backgroundColor: Colors.transparent,
                                child: GestureDetector(
                                  onTap: () {
                                    // Prevent dialog close when tapping inside the dialog
                                  },
                                  child: SizedBox(
                                    width: m.width * 0.8,
                                    height: m.height * 0.8,
                                    child: Scaffold(
                                      backgroundColor: Colors.transparent,
                                      body: Center(
                                        child: CustomContainer(
                                          width: m.width * 0.8,
                                          height: m.height * 0.8,
                                          color: colorScheme(context).surface,
                                          borderRadius: 20,
                                          child: Padding(
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 25.0, vertical: 10),
                                            child: SingleChildScrollView(
                                              child: Form(
                                                key: _formkey,
                                                child: Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  mainAxisSize:
                                                      MainAxisSize.min,
                                                  children: [
                                                    SizedBox(height: 15),
                                                    Center(
                                                      child: Text(
                                                        'Create A New User',
                                                        style:
                                                            textTheme(context)
                                                                .bodyMedium
                                                                ?.copyWith(
                                                                  color: colorScheme(
                                                                          context)
                                                                      .onSurface,
                                                                  fontSize:
                                                                      m.width *
                                                                          0.02,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w700,
                                                                ),
                                                      ),
                                                    ),
                                                    SizedBox(height: 20),
                                                    Text(
                                                      'Name',
                                                      style: textTheme(context)
                                                          .bodySmall
                                                          ?.copyWith(
                                                            color: AppColor
                                                                .adminSettingColor,
                                                            fontSize:
                                                                m.width * 0.012,
                                                          ),
                                                    ),
                                                    SizedBox(height: 10),
                                                    CustomTextFormField(
                                                      autoValidateMode:
                                                          AutovalidateMode
                                                              .onUserInteraction,
                                                      validator: (value) {
                                                        if (value!.isEmpty) {
                                                          return 'Please enter your name';
                                                        } else {
                                                          return null;
                                                        }
                                                      },
                                                      controller: name,
                                                      borderColor:
                                                          Colors.transparent,
                                                      fillColor: AppColor
                                                          .adminTextFieldColor,
                                                      borderRadius: 4,
                                                      hint: 'Enter your name',
                                                      hintSize: m.width * 0.012,
                                                      filled: true,
                                                      textStyle:
                                                          textTheme(context)
                                                              .bodySmall
                                                              ?.copyWith(
                                                                color: colorScheme(
                                                                        context)
                                                                    .onSurface,
                                                                fontSize:
                                                                    m.width *
                                                                        0.012,
                                                              ),
                                                    ),
                                                    SizedBox(height: 20),
                                                    Text(
                                                      'Sur Name',
                                                      style: textTheme(context)
                                                          .bodySmall
                                                          ?.copyWith(
                                                            color: AppColor
                                                                .adminSettingColor,
                                                            fontSize:
                                                                m.width * 0.012,
                                                          ),
                                                    ),
                                                    SizedBox(height: 10),
                                                    CustomTextFormField(
                                                      autoValidateMode:
                                                          AutovalidateMode
                                                              .onUserInteraction,
                                                      validator: (value) {
                                                        if (value!.isEmpty) {
                                                          return 'Please enter your surname';
                                                        } else {
                                                          return null;
                                                        }
                                                      },
                                                      controller: surname,
                                                      borderColor:
                                                          Colors.transparent,
                                                      fillColor: AppColor
                                                          .adminTextFieldColor,
                                                      borderRadius: 4,
                                                      hint: 'Enter SurName',
                                                      hintSize: m.width * 0.012,
                                                      filled: true,
                                                      textStyle: textTheme(
                                                              context)
                                                          .bodySmall
                                                          ?.copyWith(
                                                              color: colorScheme(
                                                                      context)
                                                                  .onSurface,
                                                              fontSize:
                                                                  m.width *
                                                                      0.012),
                                                    ),
                                                    SizedBox(height: 20),
                                                    Text(
                                                      'Email',
                                                      style: textTheme(context)
                                                          .bodySmall
                                                          ?.copyWith(
                                                            color: AppColor
                                                                .adminSettingColor,
                                                            fontSize:
                                                                m.width * 0.012,
                                                          ),
                                                    ),
                                                    SizedBox(height: 10),
                                                    CustomTextFormField(
                                                      autoValidateMode:
                                                          AutovalidateMode
                                                              .onUserInteraction,
                                                      validator: (value) {
                                                        if (value!.isEmpty) {
                                                          return 'Please enter your email';
                                                        } else {
                                                          return null;
                                                        }
                                                      },
                                                      controller: email,
                                                      borderColor:
                                                          Colors.transparent,
                                                      fillColor: AppColor
                                                          .adminTextFieldColor,
                                                      borderRadius: 4,
                                                      hint: 'Email',
                                                      hintSize: m.width * 0.012,
                                                      filled: true,
                                                      textStyle: textTheme(
                                                              context)
                                                          .bodySmall
                                                          ?.copyWith(
                                                              color: colorScheme(
                                                                      context)
                                                                  .onSurface,
                                                              fontSize:
                                                                  m.width *
                                                                      0.012),
                                                    ),
                                                    SizedBox(height: 20),
                                                    Text(
                                                      'Password',
                                                      style: textTheme(context)
                                                          .bodySmall
                                                          ?.copyWith(
                                                            color: AppColor
                                                                .adminSettingColor,
                                                            fontSize:
                                                                m.width * 0.012,
                                                          ),
                                                    ),
                                                    SizedBox(height: 10),
                                                    CustomTextFormField(
                                                      autoValidateMode:
                                                          AutovalidateMode
                                                              .onUserInteraction,
                                                      validator: (value) {
                                                        if (value!.isEmpty) {
                                                          return 'Please enter your Password';
                                                        } else {
                                                          return null;
                                                        }
                                                      },
                                                      controller: password,
                                                      borderColor:
                                                          Colors.transparent,
                                                      fillColor: AppColor
                                                          .adminTextFieldColor,
                                                      borderRadius: 4,
                                                      hint: 'Enter Password',
                                                      hintSize: m.width * 0.012,
                                                      filled: true,
                                                      textStyle: textTheme(
                                                              context)
                                                          .bodySmall
                                                          ?.copyWith(
                                                              color: colorScheme(
                                                                      context)
                                                                  .onSurface,
                                                              fontSize:
                                                                  m.width *
                                                                      .012),
                                                    ),
                                                    SizedBox(height: 20),
                                                    Text(
                                                      'Password',
                                                      style: textTheme(context)
                                                          .bodySmall
                                                          ?.copyWith(
                                                            color: AppColor
                                                                .adminSettingColor,
                                                            fontSize:
                                                                m.width * 0.012,
                                                          ),
                                                    ),
                                                    SizedBox(height: 10),
                                                    CustomTextFormField(
                                                      autoValidateMode:
                                                          AutovalidateMode
                                                              .onUserInteraction,
                                                      validator: (value) {
                                                        if (value!.isEmpty) {
                                                          return 'Please enter your contact number';
                                                        } else {
                                                          return null;
                                                        }
                                                      },
                                                      controller: contactnumber,
                                                      borderColor:
                                                          Colors.transparent,
                                                      fillColor: AppColor
                                                          .adminTextFieldColor,
                                                      borderRadius: 4,
                                                      hint:
                                                          'Enter Contact Number',
                                                      hintSize: m.width * 0.012,
                                                      filled: true,
                                                      textStyle: textTheme(
                                                              context)
                                                          .bodySmall
                                                          ?.copyWith(
                                                              color: colorScheme(
                                                                      context)
                                                                  .onSurface,
                                                              fontSize:
                                                                  m.width *
                                                                      .012),
                                                    ),
                                                    SizedBox(height: 30),
                                                    Center(
                                                      child: CustomContainer(
                                                        onTap: () async {
                                                          if (_formkey
                                                              .currentState!
                                                              .validate()) {
                                                            bool success = await userManageController.createUser(
                                                                contact_number:
                                                                    contactnumber
                                                                        .text,
                                                                email:
                                                                    email.text,
                                                                name: name.text,
                                                                password:
                                                                    password
                                                                        .text,
                                                                surName: surname
                                                                    .text);
                                                            if (success) {
                                                              ScaffoldMessenger
                                                                      .of(context)
                                                                  .showSnackBar(
                                                                SnackBar(
                                                                    content: Text(
                                                                        "User created Succesfully")),
                                                              );
                                                            } else {
                                                              ScaffoldMessenger
                                                                      .of(context)
                                                                  .showSnackBar(
                                                                SnackBar(
                                                                    content: Text(
                                                                        "Failed to create User")),
                                                              );
                                                            }
                                                          }
                                                        },
                                                        borderRadius: 100,
                                                        width: m.width * 0.5,
                                                        color:
                                                            colorScheme(context)
                                                                .secondary,
                                                        padding: EdgeInsets
                                                            .symmetric(
                                                                vertical: 10),
                                                        child: Center(
                                                          child: Text(
                                                            'Create User',
                                                            style: textTheme(
                                                                    context)
                                                                .bodySmall
                                                                ?.copyWith(
                                                                  color: colorScheme(
                                                                          context)
                                                                      .surface,
                                                                  fontSize:
                                                                      m.width *
                                                                          0.012,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w600,
                                                                ),
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        );
                      },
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
                        rows: controller.allUsersList.map((user) {
                          return DataRow(
                            cells: [
                              DataCell(Row(
                                children: [
                                  CircleAvatar(
                                    radius: 15,
                                    child: user.image != null
                                        ? Image.network(user
                                            .image!) // Use network image if available
                                        : Icon(Icons.person),
                                  ),
                                  SizedBox(width: 5),
                                  SizedBox(
                                    width: m.width * 0.22,
                                    child: Text(
                                      user.name,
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
                                user.roles.join(', '),
                                style: textTheme(context).labelMedium?.copyWith(
                                      color: colorScheme(context).onSurface,
                                      fontSize: 10,
                                      fontWeight: FontWeight.w400,
                                    ),
                              )),
                              DataCell(Text(
                                user.userCreatedAt ??
                                    'N/A', // Account created date
                                style: textTheme(context).labelMedium?.copyWith(
                                      color: colorScheme(context).onSurface,
                                      fontSize: 10,
                                      fontWeight: FontWeight.w400,
                                    ),
                              )),
                              DataCell(Text(
                                user.rolesCreated.isNotEmpty
                                    ? user.rolesCreated.join(', ')
                                    : 'N/A', // Role created date(s)
                                style: textTheme(context).labelMedium?.copyWith(
                                      color: colorScheme(context).onSurface,
                                      fontSize: 10,
                                      fontWeight: FontWeight.w400,
                                    ),
                              )),
                              DataCell(Row(
                                children: [
                                  GestureDetector(
                                    onTap: () {
                                      showDialog(
                                        context: context,
                                        barrierDismissible: true,
                                        builder: (context) => GestureDetector(
                                          onTap: () {
                                            Navigator.of(context).pop();
                                          },
                                          child: Center(
                                            child: Dialog(
                                              backgroundColor:
                                                  Colors.transparent,
                                              child: SizedBox(
                                                width: m.width * 0.8,
                                                height: m.height * 0.8,
                                                child: Scaffold(
                                                  backgroundColor:
                                                      Colors.transparent,
                                                  body: Center(
                                                    child: CustomContainer(
                                                      width: m.width * 0.8,
                                                      height: m.height * 0.8,
                                                      color:
                                                          colorScheme(context)
                                                              .surface,
                                                      borderRadius: 20,
                                                      child: Padding(
                                                        padding:
                                                            const EdgeInsets
                                                                .symmetric(
                                                                horizontal:
                                                                    25.0,
                                                                vertical: 10),
                                                        child:
                                                            SingleChildScrollView(
                                                          child: Form(
                                                            key: _formkey,
                                                            child: Column(
                                                                crossAxisAlignment:
                                                                    CrossAxisAlignment
                                                                        .start,
                                                                mainAxisSize:
                                                                    MainAxisSize
                                                                        .min,
                                                                children: [
                                                                  SizedBox(
                                                                      height:
                                                                          15),
                                                                  Center(
                                                                    child: Text(
                                                                      'Update User',
                                                                      style: textTheme(
                                                                              context)
                                                                          .bodyMedium
                                                                          ?.copyWith(
                                                                            color:
                                                                                colorScheme(context).onSurface,
                                                                            fontSize:
                                                                                m.width * 0.02,
                                                                            fontWeight:
                                                                                FontWeight.w700,
                                                                          ),
                                                                    ),
                                                                  ),
                                                                  SizedBox(
                                                                    height: 20,
                                                                  ),
                                                                  Center(
                                                                    child:
                                                                        CustomContainer(
                                                                      borderRadius:
                                                                          18,
                                                                      height:
                                                                          m.height *
                                                                              0.13,
                                                                      padding: EdgeInsets.symmetric(
                                                                          horizontal:
                                                                              15),
                                                                      borderColor:
                                                                          AppColor
                                                                              .adminSettingColor,
                                                                      child: imageAvailable
                                                                          ? Image.memory(
                                                                              imageFile,
                                                                              fit: BoxFit.cover,
                                                                            )
                                                                          : GestureDetector(
                                                                              onTap: () async {
                                                                                final image = await ImagePickerWeb.getImageAsBytes();
                                                                                setState(() {
                                                                                  imageFile = image!;
                                                                                  imageAvailable = true;
                                                                                });
                                                                              },
                                                                              child: Column(
                                                                                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                                                                children: [
                                                                                  SvgPicture.asset(
                                                                                    AppIcons.adminGalleryIcon,
                                                                                    height: 20,
                                                                                  ),
                                                                                  Text(
                                                                                    'Upload your\nphoto',
                                                                                    textAlign: TextAlign.center,
                                                                                    style: textTheme(context).bodySmall?.copyWith(color: AppColor.adminSettingColor, fontSize: 10),
                                                                                  )
                                                                                ],
                                                                              ),
                                                                            ),
                                                                    ),
                                                                  ),
                                                                  SizedBox(
                                                                      height:
                                                                          20),
                                                                  Text(
                                                                    'Name',
                                                                    style: textTheme(
                                                                            context)
                                                                        .bodySmall
                                                                        ?.copyWith(
                                                                          color:
                                                                              AppColor.adminSettingColor,
                                                                          fontSize:
                                                                              m.width * 0.012,
                                                                        ),
                                                                  ),
                                                                  SizedBox(
                                                                      height:
                                                                          10),
                                                                  CustomTextFormField(
                                                                    autoValidateMode:
                                                                        AutovalidateMode
                                                                            .onUserInteraction,
                                                                    validator:
                                                                        (value) {
                                                                      if (value!
                                                                          .isEmpty) {
                                                                        return 'Please enter your name';
                                                                      } else {
                                                                        return null;
                                                                      }
                                                                    },
                                                                    controller:
                                                                        nameCtrl,
                                                                    borderColor:
                                                                        Colors
                                                                            .transparent,
                                                                    fillColor:
                                                                        AppColor
                                                                            .adminTextFieldColor,
                                                                    borderRadius:
                                                                        4,
                                                                    hint:
                                                                        'Enter your name',
                                                                    hintSize:
                                                                        m.width *
                                                                            0.012,
                                                                    filled:
                                                                        true,
                                                                    textStyle: textTheme(
                                                                            context)
                                                                        .bodySmall
                                                                        ?.copyWith(
                                                                          color:
                                                                              colorScheme(context).onSurface,
                                                                          fontSize:
                                                                              m.width * 0.012,
                                                                        ),
                                                                  ),
                                                                  SizedBox(
                                                                      height:
                                                                          20),
                                                                  Text(
                                                                    'Email',
                                                                    style: textTheme(
                                                                            context)
                                                                        .bodySmall
                                                                        ?.copyWith(
                                                                          color:
                                                                              AppColor.adminSettingColor,
                                                                          fontSize:
                                                                              m.width * 0.012,
                                                                        ),
                                                                  ),
                                                                  SizedBox(
                                                                      height:
                                                                          10),
                                                                  CustomTextFormField(
                                                                    autoValidateMode:
                                                                        AutovalidateMode
                                                                            .onUserInteraction,
                                                                    validator:
                                                                        (value) {
                                                                      if (value!
                                                                          .isEmpty) {
                                                                        return 'Please enter your email';
                                                                      } else {
                                                                        return null;
                                                                      }
                                                                    },
                                                                    controller:
                                                                        emailCtrl,
                                                                    borderColor:
                                                                        Colors
                                                                            .transparent,
                                                                    fillColor:
                                                                        AppColor
                                                                            .adminTextFieldColor,
                                                                    borderRadius:
                                                                        4,
                                                                    hint:
                                                                        'Email',
                                                                    hintSize:
                                                                        m.width *
                                                                            0.012,
                                                                    filled:
                                                                        true,
                                                                    textStyle: textTheme(
                                                                            context)
                                                                        .bodySmall
                                                                        ?.copyWith(
                                                                            color:
                                                                                colorScheme(context).onSurface,
                                                                            fontSize: m.width * 0.012),
                                                                  ),
                                                                  SizedBox(
                                                                      height:
                                                                          20),
                                                                  Text(
                                                                    'Password',
                                                                    style: textTheme(
                                                                            context)
                                                                        .bodySmall
                                                                        ?.copyWith(
                                                                          color:
                                                                              AppColor.adminSettingColor,
                                                                          fontSize:
                                                                              m.width * 0.012,
                                                                        ),
                                                                  ),
                                                                  SizedBox(
                                                                      height:
                                                                          10),
                                                                  CustomTextFormField(
                                                                    autoValidateMode:
                                                                        AutovalidateMode
                                                                            .onUserInteraction,
                                                                    validator:
                                                                        (value) {
                                                                      if (value!
                                                                          .isEmpty) {
                                                                        return 'Please enter your Password';
                                                                      } else {
                                                                        return null;
                                                                      }
                                                                    },
                                                                    controller:
                                                                        passwordctrl,
                                                                    borderColor:
                                                                        Colors
                                                                            .transparent,
                                                                    fillColor:
                                                                        AppColor
                                                                            .adminTextFieldColor,
                                                                    borderRadius:
                                                                        4,
                                                                    hint:
                                                                        'Enter Password',
                                                                    hintSize:
                                                                        m.width *
                                                                            0.012,
                                                                    filled:
                                                                        true,
                                                                    textStyle: textTheme(
                                                                            context)
                                                                        .bodySmall
                                                                        ?.copyWith(
                                                                            color:
                                                                                colorScheme(context).onSurface,
                                                                            fontSize: m.width * .012),
                                                                  ),
                                                                  SizedBox(
                                                                      height:
                                                                          20),
                                                                  Text(
                                                                    'Contact Number',
                                                                    style: textTheme(
                                                                            context)
                                                                        .bodySmall
                                                                        ?.copyWith(
                                                                          color:
                                                                              AppColor.adminSettingColor,
                                                                          fontSize:
                                                                              m.width * 0.012,
                                                                        ),
                                                                  ),
                                                                  SizedBox(
                                                                      height:
                                                                          10),
                                                                  CustomTextFormField(
                                                                    autoValidateMode:
                                                                        AutovalidateMode
                                                                            .onUserInteraction,
                                                                    validator:
                                                                        (value) {
                                                                      if (value!
                                                                          .isEmpty) {
                                                                        return 'Please enter your contact number';
                                                                      } else {
                                                                        return null;
                                                                      }
                                                                    },
                                                                    controller:
                                                                        contactnumber,
                                                                    borderColor:
                                                                        Colors
                                                                            .transparent,
                                                                    fillColor:
                                                                        AppColor
                                                                            .adminTextFieldColor,
                                                                    borderRadius:
                                                                        4,
                                                                    hint:
                                                                        'Enter Contact Number',
                                                                    hintSize:
                                                                        m.width *
                                                                            0.012,
                                                                    filled:
                                                                        true,
                                                                    textStyle: textTheme(
                                                                            context)
                                                                        .bodySmall
                                                                        ?.copyWith(
                                                                            color:
                                                                                colorScheme(context).onSurface,
                                                                            fontSize: m.width * .012),
                                                                  ),
                                                                  SizedBox(
                                                                      height:
                                                                          30),
                                                                  Consumer<
                                                                          UserManageController>(
                                                                      builder: (context,
                                                                              userController,
                                                                              child) =>
                                                                          CustomContainer(
                                                                            onTap:
                                                                                () {
                                                                              print("Its working");
                                                                              if (_formkey.currentState?.validate() ?? false) {
                                                                                print("its valid");

                                                                                if (imageFile != null) {
                                                                                  print("byteData is $imageFile");

                                                                                  userManageController.updateUser(
                                                                                    contact_number: contactnumber.text,
                                                                                    email: emailCtrl.text,
                                                                                    name: nameCtrl.text,
                                                                                    password: passwordctrl.text,
                                                                                    context: context,
                                                                                    id: user.id,
                                                                                    profileimage: imageFile,
                                                                                  );
                                                                                } else {
                                                                                  log('image-----------{$imageFile}');
                                                                                }
                                                                              }
                                                                            },
                                                                            borderRadius:
                                                                                100,
                                                                            width:
                                                                                m.width * 0.5,
                                                                            color:
                                                                                colorScheme(context).secondary,
                                                                            padding:
                                                                                EdgeInsets.symmetric(vertical: 10),
                                                                            child:
                                                                                Center(
                                                                              child: Text(
                                                                                'Update User',
                                                                                style: textTheme(context).bodySmall?.copyWith(
                                                                                      color: colorScheme(context).surface,
                                                                                      fontSize: m.width * 0.012,
                                                                                      fontWeight: FontWeight.w600,
                                                                                    ),
                                                                              ),
                                                                            ),
                                                                          )),
                                                                ]),
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      );
                                    },
                                    child: SvgPicture.asset(
                                        AppIcons.adminEditIcon,
                                        height: 15,
                                        color: colorScheme(context).onSurface),
                                  ),
                                  SizedBox(width: 15),
                                  InkWell(
                                    onTap: () {
                                      userManageController.deleteUsers(
                                          context: context, id: user.id);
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
                      );
                    }),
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
                          _buildHeaderCell(
                              'Action', width * 0.45, context, true),
                        ],
                        rows: controller.allIncomingRequest
                            .map((incomingrequests) {
                          return DataRow(
                            cells: [
                              DataCell(Row(
                                children: [
                                  CircleAvatar(
                                      radius: 15,
                                      child: incomingrequests.image != null
                                          ? Image.network(incomingrequests
                                              .image!) // Use network image if available
                                          : Icon(Icons.person)),
                                  SizedBox(
                                    width: 10,
                                  ),
                                  SizedBox(
                                    width: m.width * 0.22,
                                    child: Text(
                                      incomingrequests.name,
                                      style: textTheme(context)
                                          .labelMedium
                                          ?.copyWith(
                                              color: colorScheme(context)
                                                  .onSurface,
                                              fontSize: 12,
                                              fontWeight: FontWeight.w400),
                                    ),
                                  ),
                                ],
                              )),
                              DataCell(Text(
                                incomingrequests.company ?? 'XYZ',
                                style: textTheme(context).labelMedium?.copyWith(
                                    color: colorScheme(context).onSurface,
                                    fontSize: 10,
                                    fontWeight: FontWeight.w400),
                              )),
                              DataCell(
                                Text(
                                  incomingrequests.userCreatedAt ?? 'N/A',
                                  style: textTheme(context)
                                      .labelMedium
                                      ?.copyWith(
                                          color: colorScheme(context).onSurface,
                                          fontSize: 10,
                                          fontWeight: FontWeight.w400),
                                ),
                              ),
                              DataCell(Row(
                                children: [
                                  CustomContainer(
                                    onTap: () {
                                      userManageController
                                          .rejectProfessionalrequests(
                                              context: context,
                                              id: incomingrequests.id
                                                  .toString());
                                    },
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
                                              color: colorScheme(context)
                                                  .secondary,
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
                                              context: context,
                                              id: incomingrequests.id
                                                  .toString());
                                    },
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
                      ),
                    );
                  }),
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
