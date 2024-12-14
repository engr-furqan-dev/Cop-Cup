import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'dart:developer';

import 'package:flutter_application_copcup/src/common/constants/app_colors.dart';
import 'package:flutter_application_copcup/src/common/constants/app_images.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_container.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_textfield.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/auth/layout/login_layout/desktop_login_layout.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/dashboard/provider/admin_dashboard_controller.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/layouts/mobile_layout/mobile_support/user_info_page.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/layouts/model/chat_message_model.dart';
import 'package:flutter_application_copcup/src/routes/go_router.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

import 'package:provider/provider.dart';

class AdminChatScreen extends StatelessWidget {
  final String image;
  final String name;
  AdminChatScreen({super.key, required this.image, required this.name});
  TextEditingController chatController = TextEditingController();

  Widget build(BuildContext context) {
    var m = MediaQuery.of(context).size;
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
            border: Border(
                bottom: BorderSide(color: AppColor.chatBorderColor),
                left: BorderSide(color: AppColor.chatBorderColor))),
        child: Column(
          children: [
            Container(
              height: m.height * 0.08,
              child: Row(
                children: [
                  SizedBox(
                    width: 10,
                  ),
                  GestureDetector(
                      onTap: () {
                        context.pop();
                      },
                      child: Icon(Icons.arrow_back)),
                  SizedBox(
                    width: 5,
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                UserInfoPage(image: image, name: name),
                          ));

                      // context.pushNamed(AppRoute.userInfoPage,
                      //     extra: {'image': image, 'name': name});
                    },
                    child: CircleAvatar(
                      radius: 20,
                      child: Image.asset(image),
                    ),
                  ),
                  SizedBox(
                    width: 10,
                  ),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        name,
                        style: textTheme(context).bodySmall?.copyWith(
                            color: AppColor.adminTextColor,
                            fontSize: m.width * 0.035,
                            fontWeight: FontWeight.w600),
                      ),
                      Text(
                        'Active now',
                        style: textTheme(context).bodySmall?.copyWith(
                              color: AppColor.adminBorderColor,
                              fontSize: m.width * 0.025,
                            ),
                      ),
                    ],
                  ),
                  Spacer(),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      SvgPicture.asset(AppIcons.videoCallIcon),
                      SizedBox(
                        width: 15,
                      ),
                      SvgPicture.asset(AppIcons.audioCallIcon),
                      SizedBox(
                        width: 15,
                      ),
                      Icon(
                        Icons.more_vert,
                        color: colorScheme(context).secondary,
                      ),
                      SizedBox(
                        width: 15,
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
                      itemCount: chatProvider.messages.length,
                      itemBuilder: (context, index) {
                        final message = chatProvider.messages[index];
                        return Align(
                            alignment: Alignment.centerRight,
                            child: buildChatMessage(message, context));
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
                        if (chatController.text.isNotEmpty) {
                          value.chatUpdate(chatController.text);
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
                        fontSize: m.width * 0.03,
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
                    color: Color(0xff84919C), fontSize: m.width * 0.02),
              ),
              SizedBox(
                width: 10,
              ),
              CircleAvatar(
                radius: 12.5,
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
