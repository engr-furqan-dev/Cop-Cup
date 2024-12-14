import 'package:flutter/material.dart';

import 'package:flutter_application_copcup/src/common/constants/app_colors.dart';
import 'package:flutter_application_copcup/src/common/constants/app_images.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_container.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/dashboard/provider/admin_dashboard_controller.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/layouts/model/chat_message_model.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:provider/provider.dart';

class UserInfoPage extends StatelessWidget {
  final String image;
  final String name;
  const UserInfoPage({super.key, required this.image, required this.name});

  @override
  Widget build(BuildContext context) {
    var m = MediaQuery.of(context).size;
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
            color: colorScheme(context).surface,
            border: Border(left: BorderSide(color: AppColor.chatBorderColor)),
            borderRadius: BorderRadius.horizontal(left: Radius.circular(0))),
        child: Column(
          children: [
            Align(
                alignment: Alignment.centerLeft,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 15.0, vertical: 10),
                  child: GestureDetector(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: Icon(Icons.arrow_back)),
                )),
            SizedBox(
              height: 30,
            ),
            CircleAvatar(
              radius: 65,
              child: Image.asset(
                image,
                fit: BoxFit.cover,
              ),
            ),
            SizedBox(
              height: 15,
            ),
            Text(name,
                style: textTheme(context).bodySmall?.copyWith(
                      color: AppColor.adminTextColor,
                      fontSize: m.width * 0.05,
                      fontWeight: FontWeight.w600,
                    )),
            Text('User',
                style: textTheme(context).bodySmall?.copyWith(
                      color: AppColor.adminBorderColor,
                      fontSize: m.width * 0.03,
                    )),
            SizedBox(
              height: 15,
            ),
            SizedBox(
              height: 10,
            ),
            Align(
              alignment: Alignment.centerLeft,
              child: Padding(
                padding: const EdgeInsets.only(left: 20.0),
                child: Text('Information',
                    style: textTheme(context).bodySmall?.copyWith(
                          color: AppColor.adminTextColor,
                          fontSize: m.width * 0.035,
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

  Widget informationContainer(
      {required String text, required String iconImage, context}) {
    var m = MediaQuery.of(context).size;
    return Padding(
      padding: const EdgeInsets.only(left: 20.0),
      child: Column(
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 16,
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
                        fontSize: m.width * 0.03,
                        fontWeight: FontWeight.w500)),
              )
            ],
          ),
          Divider(
            color: AppColor.chatBorderColor,
          ),
        ],
      ),
    );
  }
}
