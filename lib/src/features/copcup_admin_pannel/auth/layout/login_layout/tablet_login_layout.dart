import 'dart:developer';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/app_images.dart';
import 'package:flutter_application_copcup/src/common/utils/custom_snack_bar.dart';
import 'package:flutter_application_copcup/src/common/utils/validations.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_container.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_textfield.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/auth/admin_auth_controller/admin_auth_controller.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/auth/provider/admin_auth_provider.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/auth/widget/auth_widget.dart';
import 'package:flutter_application_copcup/src/routes/go_router.dart';
import 'package:go_router/go_router.dart';
import 'package:loader_overlay/loader_overlay.dart';
import 'package:provider/provider.dart';

import '../../../../../common/constants/global_variable.dart';

class TabletLoginLayout extends StatelessWidget {
  TabletLoginLayout.TabletLoginLayoutPage({super.key});

  TextEditingController emailCtrl =
      TextEditingController(text: "khawajasaim@gmail.com");
  TextEditingController passwordCtrl = TextEditingController(text: '12345678');
  final AdminAuthControllers adminAuthController = AdminAuthControllers();
  final _formKey = GlobalKey<FormState>();
  @override
  @override
  Widget build(BuildContext context) {
    var m = MediaQuery.of(context).size;
    return Scaffold(
        body: CustomContainer(
      image: DecorationImage(
          image: AssetImage(AppImages.adminVerifiedOtpImage),
          fit: BoxFit.cover),
      child: Center(
        child: Align(
          alignment: Alignment.centerRight,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(24),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 3, sigmaY: 3),
              child: CustomContainer(
                width: m.width * 0.4,
                padding: EdgeInsets.symmetric(vertical: 10, horizontal: 20),
                borderRadius: 24,
                margin: EdgeInsets.only(right: 50),
                color: colorScheme(context).surface.withOpacity(.15),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: SingleChildScrollView(
                    child: Form(
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'Login Tablet',
                            style: textTheme(context).titleMedium?.copyWith(
                                  color: colorScheme(context).surface,
                                  fontWeight: FontWeight.w700,
                                  fontSize: m.width * .018,
                                ),
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          Text(
                            'Login to access to in any of our services. ',
                            style: textTheme(context).titleMedium?.copyWith(
                                  color: colorScheme(context)
                                      .surface
                                      .withOpacity(.8),
                                  fontWeight: FontWeight.w400,
                                  fontSize: m.width * .012,
                                ),
                          ),
                          SizedBox(
                            height: 25,
                          ),
                          Text(
                            'Email address',
                            style: textTheme(context).titleMedium?.copyWith(
                                  color: colorScheme(context).surface,
                                  fontWeight: FontWeight.w400,
                                  fontSize: m.width * .012,
                                ),
                          ),
                          SizedBox(
                            height: 5,
                          ),
                          CustomTextFormField(
                            validationType: ValidationType.email,
                            errorTextStyle:
                                textTheme(context).titleMedium?.copyWith(
                                      color: colorScheme(context).error,
                                      fontWeight: FontWeight.w400,
                                      fontSize: m.width * .012,
                                    ),
                            controller: emailCtrl,
                            autoValidateMode:
                                AutovalidateMode.onUserInteraction,
                            contentPadding: EdgeInsets.symmetric(
                                horizontal: 10, vertical: m.width * 0.0135),
                            isDense: true,
                            fillColor: Colors.transparent,
                            borderColor:
                                colorScheme(context).surface.withOpacity(.35),
                            focusBorderColor:
                                colorScheme(context).surface.withOpacity(.35),
                            borderRadius: m.width * 0.01,
                            textStyle: textTheme(context).bodySmall?.copyWith(
                                color: colorScheme(context).surface,
                                fontSize: m.width * 0.015),
                            cursorColor: colorScheme(context).surface,
                            filled: true,
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          Padding(
                            padding:
                                const EdgeInsets.symmetric(horizontal: 0.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Password',
                                  style:
                                      textTheme(context).titleMedium?.copyWith(
                                            color: colorScheme(context).surface,
                                            fontWeight: FontWeight.w400,
                                            fontSize: m.width * .012,
                                          ),
                                ),
                                Consumer<AdminAuthController>(
                                  builder: (context, value, child) => SizedBox(
                                    child: Row(
                                      children: [
                                        GestureDetector(
                                          onTap: () {
                                            value.hideToggleUpdate();
                                          },
                                          child: Icon(
                                            value.hideToggle == false
                                                ? Icons.visibility
                                                : Icons.visibility_off,
                                            color: colorScheme(context).surface,
                                            size: m.width * 0.015,
                                          ),
                                        ),
                                        SizedBox(
                                          width: 5,
                                        ),
                                        Text(
                                          value.hideToggle == false
                                              ? 'UnHide'
                                              : 'Hide',
                                          style: textTheme(context)
                                              .titleMedium
                                              ?.copyWith(
                                                color: colorScheme(context)
                                                    .surface,
                                                fontWeight: FontWeight.w400,
                                                fontSize: m.width * .012,
                                              ),
                                        ),
                                      ],
                                    ),
                                  ),
                                )
                              ],
                            ),
                          ),
                          SizedBox(
                            height: 5,
                          ),
                          Consumer<AdminAuthController>(
                            builder: (context, value, child) =>
                                CustomTextFormField(
                              // validationType: ValidationType.password,
                              validator: (value) => Validation.fieldValidation(
                                  value, 'Please Enter Password'),
                              controller: passwordCtrl,
                              errorTextStyle:
                                  textTheme(context).titleMedium?.copyWith(
                                        color: colorScheme(context).error,
                                        fontWeight: FontWeight.w400,
                                        fontSize: m.width * .012,
                                      ),
                              autoValidateMode:
                                  AutovalidateMode.onUserInteraction,
                              contentPadding: EdgeInsets.symmetric(
                                  horizontal: 10, vertical: m.width * 0.0135),
                              isDense: true,
                              obscureText: value.hideToggle,
                              fillColor: Colors.transparent,
                              borderColor:
                                  colorScheme(context).surface.withOpacity(.35),
                              focusBorderColor:
                                  colorScheme(context).surface.withOpacity(.35),
                              borderRadius: m.width * 0.01,
                              textStyle: textTheme(context).bodySmall?.copyWith(
                                  color: colorScheme(context).surface,
                                  fontSize: m.width * 0.015),
                              cursorColor: colorScheme(context).surface,
                              filled: true,
                            ),
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          Text(
                            'Use 8 or more characters with a mix of letters, numbers & symbols',
                            style: textTheme(context).bodySmall?.copyWith(
                                color: colorScheme(context).surface,
                                fontSize: m.width * .012,
                                fontWeight: FontWeight.w400),
                          ),
                          SizedBox(
                            height: 20,
                          ),
                          Column(
                            children: List.generate(2, (index) {
                              return Padding(
                                padding: EdgeInsets.symmetric(vertical: 5.0),
                                child: Consumer<AdminAuthController>(
                                  builder: (context, value, child) => Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Padding(
                                        padding:
                                            const EdgeInsets.only(top: 2.0),
                                        child: CustomContainer(
                                          onTap: () {
                                            value.checkBoxIndexUpdate(index);
                                            log('chech box value :${value.checkBoxIndex}');
                                          },
                                          height: m.width * 0.015,
                                          width: m.width * 0.015,
                                          color: colorScheme(context).surface,
                                          child: value.checkBoxIndex[index]
                                              ? SizedBox()
                                              : Center(
                                                  child: Icon(
                                                    Icons.check,
                                                    size: m.width * 0.012,
                                                  ),
                                                ),
                                        ),
                                      ),
                                      SizedBox(
                                        width: 8,
                                      ),
                                      Expanded(
                                        child: index == 0
                                            ? richText(context, m.width * 0.011)
                                            : Text(
                                                'Subscribe to our monthly newsletter',
                                                style: textTheme(context)
                                                    .bodySmall
                                                    ?.copyWith(
                                                        color:
                                                            colorScheme(context)
                                                                .surface,
                                                        fontSize:
                                                            m.width * 0.011,
                                                        fontWeight:
                                                            FontWeight.w400),
                                              ),
                                      )
                                    ],
                                  ),
                                ),
                              );
                            }),
                          ),
                          SizedBox(
                            height: 20,
                          ),
                          CustomContainer(
                            borderRadius: 100,
                            onTap: () {
                              final overlay = context.loaderOverlay;

                              if (_formKey.currentState!.validate()) {
                                final overlay = context.loaderOverlay;

                                overlay.show();
                                adminAuthController.loginAdmin(
                                  email: emailCtrl.text,
                                  password: passwordCtrl.text,
                                  onSuccess: (message) async {
                                    overlay.hide();
                                    showSnackbar(message: 'Sucess$message');

                                    context.pushNamed(
                                        AppRoute.adminOtpVerifiedPage,
                                        extra: {'email': emailCtrl.text});
                                  },
                                  onError: (error) {
                                    showSnackbar(message: error, isError: true);
                                  },
                                );
                              }
                            },
                            width: m.width * 0.15,
                            color: colorScheme(context).secondary,
                            padding: EdgeInsets.symmetric(vertical: 10),
                            child: Center(
                              child: Text(
                                'Login',
                                style: textTheme(context).titleMedium?.copyWith(
                                      color: colorScheme(context).surface,
                                      fontWeight: FontWeight.w500,
                                      fontSize: m.width * .015,
                                    ),
                              ),
                            ),
                          ),
                          SizedBox(
                            height: 8,
                          ),
                          // RichText(
                          //     text: TextSpan(children: [
                          //   TextSpan(
                          //     text: 'Don’t have an account?',
                          //     style: textTheme(context).bodySmall?.copyWith(
                          //           color: colorScheme(context)
                          //               .surface
                          //               .withOpacity(.8),
                          //           fontWeight: FontWeight.w300,
                          //           fontSize: m.width * .012,
                          //         ),
                          //   ),
                          //   TextSpan(
                          //     text: ' Create Account',
                          //     style: textTheme(context).bodySmall?.copyWith(
                          //           color: colorScheme(context).surface,
                          //           fontWeight: FontWeight.w500,
                          //           fontSize: m.width * .012,
                          //         ),
                          //   )
                          // ])),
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
    ));
  }
}
