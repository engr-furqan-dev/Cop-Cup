import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/app_colors.dart';
import 'package:flutter_application_copcup/src/common/constants/app_images.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_app_bar.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_buton.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_textfield.dart';
import 'package:flutter_application_copcup/src/features/seller/auth/seller_provider.dart';
import 'package:flutter_application_copcup/src/routes/go_router.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class SellerCreatePasswordPage extends StatelessWidget {
  SellerCreatePasswordPage({super.key});
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();

  @override
  final _formkey = GlobalKey<FormState>();
  Widget build(BuildContext context) {
    final provider = Provider.of<SellerAuthProvider>(context);
    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: CustomAppBar(
        title: 'Create New Pin',
        onLeadingPressed: () {
          context.pop();
        },
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 15.0),
        child: Form(
          key: _formkey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Image.asset(
                  AppImages.createPasswordImage,
                  height: 210,
                ),
              ),
              SizedBox(
                height: 20,
              ),
              Text(
                'Create Your New Password',
                style: textTheme(context)
                    .titleMedium
                    ?.copyWith(fontSize: 16, color: AppColor.naviBlueColor),
              ),
              SizedBox(
                height: 20,
              ),
              CustomTextFormField(
                obscureText: provider.createdPassword,
                hint: 'Password',
                autoValidateMode: AutovalidateMode.onUserInteraction,
                validationType: ValidationType.password,
                borderRadius: 12,
                hintColor: colorScheme(context).onSurface.withOpacity(.5),
                controller: passwordController,
                filled: true,
                fillColor: colorScheme(context).surface,
                borderColor: colorScheme(context).onSurface.withOpacity(.10),
                height: 60,
                focusBorderColor:
                    colorScheme(context).onSurface.withOpacity(.10),
                contentPadding:
                    EdgeInsets.symmetric(vertical: 15, horizontal: 10),
                prefixIcon: Padding(
                  padding: const EdgeInsets.all(15.0),
                  child: SvgPicture.asset(
                    AppIcons.lockIcon,
                    height: 19,
                  ),
                ),
                // obscureText: provider.visibility,
                suffixIcon: Padding(
                    padding: const EdgeInsets.all(18.0),
                    child: Consumer<SellerAuthProvider>(
                      builder: (context, value, child) {
                        return GestureDetector(
                          onTap: () {
                            value.createdPasswordvisibilityChange();
                          },
                          child: Icon(value.createdPassword == false
                              ? Icons.visibility
                              : Icons.visibility_off),
                        );
                      },
                    )),
                isDense: true,
              ),
              SizedBox(
                height: 15,
              ),
              CustomTextFormField(
                obscureText: provider.confirmPassword,
                hint: 'Confirm New Password',
                autoValidateMode: AutovalidateMode.onUserInteraction,
                // validationType: ValidationType.password,
                validator: (val) {
                  if (val!.isEmpty) {
                    return 'Please enter your password';
                  } else if (val.length < 8) {
                    return 'Password must be at least 8 characters long'; // Message for minimum length
                  } else if (passwordController.selection ==
                      confirmPasswordController.text) {
                    return 'Password not match';
                  }
                },
                borderRadius: 12,
                hintColor: colorScheme(context).onSurface.withOpacity(.5),
                controller: confirmPasswordController,
                filled: true,
                fillColor: colorScheme(context).surface,
                borderColor: colorScheme(context).onSurface.withOpacity(.10),
                height: 60,
                focusBorderColor:
                    colorScheme(context).onSurface.withOpacity(.10),
                contentPadding:
                    EdgeInsets.symmetric(vertical: 15, horizontal: 10),
                prefixIcon: Padding(
                  padding: const EdgeInsets.all(15.0),
                  child: SvgPicture.asset(
                    AppIcons.lockIcon,
                    height: 19,
                  ),
                ),
                // obscureText: provider.visibility,
                suffixIcon: Padding(
                    padding: const EdgeInsets.all(18.0),
                    child: Consumer<SellerAuthProvider>(
                      builder: (context, value, child) {
                        return GestureDetector(
                          onTap: () {
                            value.confirmPasswordvisibilityChange();
                          },
                          child: Icon(value.confirmPassword == false
                              ? Icons.visibility
                              : Icons.visibility_off),
                        );
                      },
                    )),
                isDense: true,
              ),
              SizedBox(
                height: 80,
              ),
              CustomButton(
                text: 'Continue',
                onPressed: () {
                  if (_formkey.currentState!.validate()) {
                    context.pushNamed(AppRoute.sellerBottomBar);
                  }
                },
                iconColor: colorScheme(context).secondary,
                backgroundColor: colorScheme(context).secondary,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
