import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/app_colors.dart';
import 'package:flutter_application_copcup/src/common/constants/app_images.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_application_copcup/src/theme/text_theme.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../common/widgets/custom_textfield.dart';

class SignInPage extends StatefulWidget {
  const SignInPage({super.key});

  @override
  State<SignInPage> createState() => _SignInPageState();
}

class _SignInPageState extends State<SignInPage> {
  @override
  TextEditingController emailController = TextEditingController();
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 15.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 50),
            Text(
              'Let’s Sign In.!',
              style: appTextTheme.titleLarge,
            ),
            SizedBox(
              height: 10,
            ),
            Text(
              'Fill the information to login account!',
              style: textTheme(context).bodyLarge?.copyWith(
                  color: AppColor.appGreyColor,
                  fontWeight: FontWeight.w700,
                  fontSize: 14),
            ),
            SizedBox(
              height: 30,
            ),
            CustomTextFormField(
              hint: 'Email',
              borderRadius: 12,
              hintColor: colorScheme(context).onSurface.withOpacity(.5),
              controller: emailController,
              filled: true,
              fillColor: colorScheme(context).surface,
              borderColor: colorScheme(context).onSurface.withOpacity(.10),
              height: 60,
              focusBorderColor: colorScheme(context).onSurface.withOpacity(.10),
              contentPadding:
                  EdgeInsets.symmetric(vertical: 15, horizontal: 10),
              prefixIcon: Padding(
                padding: const EdgeInsets.all(15.0),
                child: SvgPicture.asset(
                  AppIcons.emailIcon,
                  height: 15,
                ),
              ),
              isDense: true,
            ),
            SizedBox(
              height: 10,
            ),
            CustomTextFormField(
              hint: 'Password',
              borderRadius: 12,
              hintColor: colorScheme(context).onSurface.withOpacity(.5),
              controller: emailController,
              filled: true,
              fillColor: colorScheme(context).surface,
              borderColor: colorScheme(context).onSurface.withOpacity(.10),
              height: 60,
              focusBorderColor: colorScheme(context).onSurface.withOpacity(.10),
              contentPadding:
                  EdgeInsets.symmetric(vertical: 15, horizontal: 10),
              prefixIcon: Padding(
                padding: const EdgeInsets.all(15.0),
                child: SvgPicture.asset(
                  AppIcons.lockIcon,
                  height: 19,
                ),
              ),
              suffixIcon: Padding(
                padding: const EdgeInsets.all(18.0),
                child: SvgPicture.asset(
                  AppIcons.visibilityIcon,
                  height: 19,
                  color: AppColor.appGreyColor,
                ),
              ),
              isDense: true,
            ),
            SizedBox(
              height: 10,
            ),
            Row(
              children: [
                Container(
                  height: 19,
                  width: 19,
                  decoration: BoxDecoration(
                      border: Border.all(
                          color: AppColor.appGreenColor, width: 1.5)),
                ),
                Text(
                  'Remember Me',
                  style: textTheme(context)
                      .bodyLarge
                      ?.copyWith(color: AppColor.appGreyColor),
                )
              ],
            )
          ],
        ),
      ),
    );
  }
}
