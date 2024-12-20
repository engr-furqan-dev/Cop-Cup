import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/app_colors.dart';
import 'package:flutter_application_copcup/src/common/constants/app_images.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_container.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_textfield.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/admin_dashboard/provider/admin_dashboard_controller.dart';
import 'package:flutter_application_copcup/src/routes/go_router.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class MobileSupportPage extends StatefulWidget {
  const MobileSupportPage({
    super.key,
  });

  @override
  State<MobileSupportPage> createState() => _MobileSupportPageState();
}

class _MobileSupportPageState extends State<MobileSupportPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  TextEditingController controller = TextEditingController();

  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<AdminDashboardController>(context, listen: false)
          .initialFunctionCall();
    });
    _tabController = TabController(length: 2, vsync: this);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<AdminDashboardController>(context);
    var m = MediaQuery.of(context).size;
    return CustomContainer(
      width: m.width * 1,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15.0),
        child: Column(
          children: [
            Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 10.0, vertical: 10),
              child: Row(
                children: [
                  Stack(
                    alignment: Alignment.bottomRight,
                    children: [
                      Container(
                        height: 35,
                        width: 35,
                        decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                                color: colorScheme(context).secondary),
                            color: colorScheme(context).surface),
                        child: Padding(
                          padding: const EdgeInsets.all(5.0),
                          child: Image.asset(AppImages.userImage),
                        ),
                      ),
                      Icon(
                        Icons.circle,
                        color: colorScheme(context).secondary,
                        size: 10,
                      )
                    ],
                  ),
                  Spacer(),
                  Container(
                    height: 27,
                    width: 27,
                    decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: Color(0xffDFDFDF), width: 1),
                        color: colorScheme(context).surface),
                    child: Padding(
                      padding: const EdgeInsets.only(left: 7.0),
                      child: Icon(
                        Icons.arrow_back_ios,
                        size: 15,
                        color: AppColor.adminIconColor,
                      ),
                    ),
                  ),
                  SizedBox(
                    width: 10,
                  ),
                  Container(
                    height: 27,
                    width: 27,
                    decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: Color(0xffDFDFDF), width: 1),
                        color: colorScheme(context).surface),
                    child: Icon(
                      Icons.edit,
                      size: 15,
                      color: AppColor.adminIconColor,
                    ),
                  )
                ],
              ),
            ),
            Row(
              children: [
                Expanded(
                    child: TabBar(
                        dividerColor: Colors.transparent,
                        labelPadding: EdgeInsets.symmetric(horizontal: 8),
                        labelColor: colorScheme(context).secondary,
                        labelStyle: textTheme(context)
                            .bodySmall
                            ?.copyWith(fontSize: m.width * 0.04),
                        isScrollable: true,
                        tabAlignment: TabAlignment.start,
                        controller: _tabController,
                        tabs: [
                      Tab(
                        text: 'All Conversations',
                      ),
                      Tab(
                        text: 'Archived',
                      )
                    ])),
                InkWell(onTap: () {}, child: Icon(Icons.more_vert))
              ],
            ),
            SizedBox(
              height: 10,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 5.0),
              child: Consumer<AdminDashboardController>(
                builder: (context, value, child) => CustomTextFormField(
                  contentPadding:
                      EdgeInsets.symmetric(vertical: 11, horizontal: 10),
                  isDense: true,
                  fillColor: colorScheme(context).surface,
                  borderRadius: 11,
                  hint: 'Search...',
                  controller: controller,
                  onChanged: (p0) {
                    value.searchUser(p0);
                    log('message');
                  },
                  borderColor: Color(0xffE6E6E6),
                  prefixIcon: Padding(
                    padding: EdgeInsets.symmetric(vertical: 11.5),
                    child: SvgPicture.asset(
                      AppIcons.searchInActiveIcon,
                      color: AppColor.adminIconColor,
                      height: 8,
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(
              height: 10,
            ),
            Expanded(
                child: TabBarView(controller: _tabController, children: [
              Expanded(
                  child: ListView.builder(
                itemCount: provider.filteredList.length,
                itemBuilder: (context, index) => Padding(
                  padding: const EdgeInsets.symmetric(vertical: 5.0),
                  child: Consumer<AdminDashboardController>(
                    builder: (context, value, child) => Container(
                      child: GestureDetector(
                        onTap: () {
                          context.pushNamed(AppRoute.adminChatScreen, extra: {
                            'image': provider.filteredList[index].image,
                            'name': provider.filteredList[index].name,
                          });
                          log('Image path copy');
                        },
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          // mainAxisAlignment:
                          //     MainAxisAlignment.spaceBetween,
                          children: [
                            CircleAvatar(
                              radius: 18,
                              child: Image.asset(
                                value.filteredList[index].image,
                                fit: BoxFit.cover,
                              ),
                            ),
                            SizedBox(
                              width: 10,
                            ),
                            Expanded(
                              child: Column(
                                children: [
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Container(
                                        // height: 17,
                                        child: Text(
                                          value.filteredList[index].name,
                                          overflow: TextOverflow.ellipsis,
                                          style: textTheme(context)
                                              .bodySmall
                                              ?.copyWith(
                                                  fontSize: 14,
                                                  color:
                                                      AppColor.adminTextColor,
                                                  fontWeight: FontWeight.w600),
                                        ),
                                      ),
                                      Text(
                                        value.filteredList[index].time,
                                        style: textTheme(context)
                                            .bodySmall
                                            ?.copyWith(
                                                fontSize: 12,
                                                color: Color(0xff84919C),
                                                fontWeight: FontWeight.w600),
                                      ),
                                    ],
                                  ),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Container(
                                        child: Text(
                                          value.filteredList[index].recentMsg,
                                          overflow: TextOverflow.ellipsis,
                                          style: textTheme(context)
                                              .bodySmall
                                              ?.copyWith(
                                                  color: Color(0xff84919C),
                                                  fontWeight: FontWeight.w600),
                                        ),
                                      ),
                                      Icon(
                                        Icons.circle,
                                        color: AppColor.adminUnreadMsgColor,
                                        size: 10,
                                      )
                                    ],
                                  ),
                                ],
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              )),
              Expanded(
                  child: ListView.builder(
                itemCount: provider.filteredList.length,
                itemBuilder: (context, index) => Padding(
                  padding: const EdgeInsets.symmetric(vertical: 5.0),
                  child: Consumer<AdminDashboardController>(
                    builder: (context, value, child) => Container(
                      child: GestureDetector(
                        onTap: () {
                          context.pushNamed(AppRoute.adminChatScreen, extra: {
                            'image': provider.filteredList[index].image,
                            'name': provider.filteredList[index].name,
                          });
                          log('Image path copy');
                        },
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          // mainAxisAlignment:
                          //     MainAxisAlignment.spaceBetween,
                          children: [
                            CircleAvatar(
                              radius: 18,
                              child: Image.asset(
                                value.filteredList[index].image,
                                fit: BoxFit.cover,
                              ),
                            ),
                            SizedBox(
                              width: 10,
                            ),
                            Expanded(
                              child: Column(
                                children: [
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Container(
                                        // height: 17,
                                        child: Text(
                                          value.filteredList[index].name,
                                          overflow: TextOverflow.ellipsis,
                                          style: textTheme(context)
                                              .bodySmall
                                              ?.copyWith(
                                                  fontSize: 14,
                                                  color:
                                                      AppColor.adminTextColor,
                                                  fontWeight: FontWeight.w600),
                                        ),
                                      ),
                                      Text(
                                        value.filteredList[index].time,
                                        style: textTheme(context)
                                            .bodySmall
                                            ?.copyWith(
                                                fontSize: 12,
                                                color: Color(0xff84919C),
                                                fontWeight: FontWeight.w600),
                                      ),
                                    ],
                                  ),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Container(
                                        child: Text(
                                          value.filteredList[index].recentMsg,
                                          overflow: TextOverflow.ellipsis,
                                          style: textTheme(context)
                                              .bodySmall
                                              ?.copyWith(
                                                  color: Color(0xff84919C),
                                                  fontWeight: FontWeight.w600),
                                        ),
                                      ),
                                      Icon(
                                        Icons.circle,
                                        color: AppColor.adminUnreadMsgColor,
                                        size: 10,
                                      )
                                    ],
                                  ),
                                ],
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              )),
            ]))
          ],
        ),
      ),
    );
  }
}
