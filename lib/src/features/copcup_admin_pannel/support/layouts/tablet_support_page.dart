import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/app_colors.dart';
import 'package:flutter_application_copcup/src/common/constants/app_images.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_container.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_textfield.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/admin_dashboard/provider/admin_dashboard_controller.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/model/chat_message_model.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/admin_dashboard/widget/user_chat_widget.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:provider/provider.dart';

class TabletSupportPage extends StatefulWidget {
  const TabletSupportPage({super.key});

  @override
  State<TabletSupportPage> createState() => _TabletSupportPageState();
}

class _TabletSupportPageState extends State<TabletSupportPage> {
  TextEditingController chatController = TextEditingController();

  Widget build(BuildContext context) {
    var m = MediaQuery.of(context).size;

    return Expanded(
      // margin: EdgeInsets.only(right: 10),
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Support',
                style: textTheme(context).bodyMedium?.copyWith(
                    color: colorScheme(context).onSurface,
                    fontSize: m.width * 0.017),
              ),
              Text(
                'Administer and oversee user accounts and privileges within the platform.',
                style: textTheme(context).bodySmall?.copyWith(
                    color: colorScheme(context).onSurface.withOpacity(.5),
                    fontSize: m.width * 0.0135),
              ),
              SizedBox(
                height: 10,
              ),
              Stack(
                alignment: Alignment.centerRight,
                children: [
                  CustomContainer(
                    color: colorScheme(context).surface,
                    height: m.height * 0.85,
                    borderRadius: 12,
                    boxShadow: [
                      BoxShadow(
                        offset: Offset(0, 4),
                        blurRadius: 30,
                        color: AppColor.adminChatShadowColor.withOpacity(.1),
                      )
                    ],
                    child: Row(
                      children: [
                        UserChatWidget(
                          width: m.width * 0.2,
                          recentMsgSize: m.width * 0.01,
                          timeSize: m.width * 0.012,
                          userNameSize: m.width * 0.0125,
                        ),
                        SizedBox(
                          width: 10,
                        ),
                        Expanded(
                          child: Container(
                            decoration: BoxDecoration(
                                border: Border(
                                    bottom: BorderSide(
                                        color: AppColor.chatBorderColor),
                                    left: BorderSide(
                                        color: AppColor.chatBorderColor))),
                            child: Column(
                              children: [
                                Container(
                                  height: m.height * 0.1,
                                  child: Row(
                                    children: [
                                      SizedBox(
                                        width: 10,
                                      ),
                                      Consumer<AdminDashboardController>(
                                        builder: (context, value, child) =>
                                            GestureDetector(
                                          onTap: () {
                                            value.tabletShowProfileFun();
                                          },
                                          child: CircleAvatar(
                                            radius: 20,
                                            child: Image.asset(
                                                value.getChatUserImage),
                                          ),
                                        ),
                                      ),
                                      SizedBox(
                                        width: 10,
                                      ),
                                      Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'Annette Black',
                                            style: textTheme(context)
                                                .bodySmall
                                                ?.copyWith(
                                                    color:
                                                        AppColor.adminTextColor,
                                                    fontSize: m.width * 0.0135,
                                                    fontWeight:
                                                        FontWeight.w600),
                                          ),
                                          Text(
                                            'Active now',
                                            style: textTheme(context)
                                                .bodySmall
                                                ?.copyWith(
                                                  color:
                                                      AppColor.adminBorderColor,
                                                  fontSize: m.width * 0.01,
                                                ),
                                          ),
                                        ],
                                      ),
                                      Spacer(),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.end,
                                        children: [
                                          SvgPicture.asset(
                                              AppIcons.videoCallIcon),
                                          SizedBox(
                                            width: m.width * 0.01,
                                          ),
                                          SvgPicture.asset(
                                              AppIcons.audioCallIcon),
                                          SizedBox(
                                            width: m.width * 0.01,
                                          ),
                                          Icon(
                                            Icons.more_vert,
                                            color:
                                                colorScheme(context).secondary,
                                          ),
                                          SizedBox(
                                            width: m.width * 0.01,
                                          )
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                                Divider(
                                  color: AppColor.chatBorderColor,
                                ),
                                Expanded(
                                  child: Consumer<AdminDashboardController>(
                                    builder: (context, chatProvider, child) {
                                      return GestureDetector(
                                        onTap: () {
                                          chatProvider.tabletShowProfileFalse();
                                          log('message');
                                        },
                                        child: ListView.builder(
                                          itemCount:
                                              chatProvider.messages.length,
                                          itemBuilder: (context, index) {
                                            final message =
                                                chatProvider.messages[index];
                                            return Align(
                                                alignment:
                                                    Alignment.centerRight,
                                                child: buildChatMessage(
                                                    message, context));
                                          },
                                        ),
                                      );
                                    },
                                  ),
                                ),
                                Consumer<AdminDashboardController>(
                                  builder: (context, value, child) => Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: CustomTextFormField(
                                      controller: chatController,
                                      onFieldSubmitted: (p0) {
                                        if (chatController.text.isNotEmpty) {
                                          value.chatUpdate(chatController.text);
                                          chatController.clear();
                                        }
                                      },
                                      hint: 'Type message here.....',
                                      suffixIcon: GestureDetector(
                                          onTap: () {
                                            if (chatController
                                                .text.isNotEmpty) {
                                              value.chatUpdate(
                                                  chatController.text);
                                              chatController.clear();
                                            }
                                            log('Smessage send ');
                                          },
                                          child: Icon(Icons.send)),
                                    ),
                                  ),
                                )
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Consumer<AdminDashboardController>(
                    builder: (context, value, child) => value
                                .tabletProfileShow ==
                            false
                        ? SizedBox()
                        : Container(
                            height: m.height * 0.85,
                            width: m.width * 0.25,
                            decoration: BoxDecoration(
                                color: colorScheme(context).surface,
                                border: Border(
                                    left: BorderSide(
                                        color: AppColor.chatBorderColor)),
                                borderRadius: BorderRadius.horizontal(
                                    left: Radius.circular(0))),
                            child: SingleChildScrollView(
                              child: Column(
                                children: [
                                  Container(
                                    height: m.height * 0.1,
                                  ),
                                  Divider(
                                    color: AppColor.chatBorderColor,
                                  ),
                                  SizedBox(
                                    height: 30,
                                  ),
                                  Consumer<AdminDashboardController>(
                                    builder: (context, value, child) =>
                                        CircleAvatar(
                                      radius: 65,
                                      child: Image.asset(
                                        value.getChatUserImage,
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    height: 15,
                                  ),
                                  Text('Annette Black',
                                      style: textTheme(context)
                                          .bodySmall
                                          ?.copyWith(
                                            color: AppColor.adminTextColor,
                                            fontSize: m.width * 0.017,
                                            fontWeight: FontWeight.w600,
                                          )),
                                  Text('User',
                                      style: textTheme(context)
                                          .bodySmall
                                          ?.copyWith(
                                            color: AppColor.adminBorderColor,
                                            fontSize: m.width * 0.012,
                                          )),
                                  SizedBox(
                                    height: 15,
                                  ),
                                  Divider(
                                    color: AppColor.chatBorderColor,
                                  ),
                                  SizedBox(
                                    height: 10,
                                  ),
                                  Align(
                                    alignment: Alignment.centerLeft,
                                    child: Padding(
                                      padding:
                                          const EdgeInsets.only(left: 20.0),
                                      child: Text('Information',
                                          style: textTheme(context)
                                              .bodySmall
                                              ?.copyWith(
                                                color: AppColor.adminTextColor,
                                                fontSize: m.width * 0.012,
                                                fontWeight: FontWeight.w600,
                                              )),
                                    ),
                                  ),
                                  SizedBox(
                                    height: 10,
                                  ),
                                  informationContainer(
                                      context: context,
                                      text: '(666) 448 551',
                                      iconImage: AppIcons.audioCallIcon),
                                  SizedBox(
                                    height: 10,
                                  ),
                                  informationContainer(
                                      context: context,
                                      text: 'AnnettedBlack@gmail.com',
                                      iconImage: AppIcons.adminEmailIcon),
                                  SizedBox(
                                    height: 10,
                                  ),
                                  informationContainer(
                                      context: context,
                                      text: '240',
                                      iconImage: AppIcons.adminViewIcon),
                                  SizedBox(
                                    height: 10,
                                  ),
                                  Divider(
                                    color: AppColor.chatBorderColor,
                                  ),
                                ],
                              ),
                            ),
                          ),
                  )
                ],
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget informationContainer(
      {required String text, required String iconImage, context}) {
    var m = MediaQuery.of(context).size;
    return Padding(
      padding: const EdgeInsets.only(left: 20.0),
      child: Row(
        children: [
          CircleAvatar(
            radius: 12,
            backgroundColor: Color(0xffF9F9F9),
            child: SvgPicture.asset(
              iconImage,
              height: 12,
            ),
          ),
          SizedBox(
            width: 10,
          ),
          Expanded(
            child: Text(text,
                style: textTheme(context).bodySmall?.copyWith(
                    color: Color(0xff84919C),
                    fontSize: m.width * 0.012,
                    fontWeight: FontWeight.w500)),
          )
        ],
      ),
    );
  }

  Widget buildChatMessage(ChatMessage chatMessage, context) {
    var m = MediaQuery.of(context).size;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          CustomContainer(
            padding: EdgeInsets.symmetric(horizontal: 15, vertical: 5),
            borderRadius: 10,
            color: Color(0xffE0F0FF),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  chatMessage.message,
                  style: textTheme(context).bodySmall?.copyWith(
                        color: Color(0xff84919C),
                        fontSize: m.width * 0.0135,
                      ),
                ),
              ],
            ),
          ),
          SizedBox(
            height: 5,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                chatMessage.time,
                style: TextStyle(
                    color: Color(0xff84919C), fontSize: m.width * 0.0110),
              ),
              SizedBox(
                width: 10,
              ),
              CircleAvatar(
                radius: 10,
                child: Image.asset(
                  AppImages.sellerUser,
                  fit: BoxFit.cover,
                ),
              )
            ],
          ),
        ],
      ),
    );
  }
}
