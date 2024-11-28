import 'package:flutter/material.dart';

import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_application_copcup/src/common/utils/custom_snack_bar.dart';
import 'package:flutter_application_copcup/src/common/utils/validations.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_buton.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_textfield.dart';
import 'package:flutter_application_copcup/src/features/responsible/responsible_auth/responsible_auth_controller/responsible_auth_controller.dart';

import 'package:flutter_application_copcup/src/routes/go_router.dart';

import 'package:go_router/go_router.dart';

class ResponsibleSignUpPage extends StatelessWidget {
  ResponsibleSignUpPage({super.key});

  final email = TextEditingController();
  final companyName = TextEditingController();
  final mangerName = TextEditingController();
  final businessType = TextEditingController();
  final phoneNo = TextEditingController();
  final address = TextEditingController();
  final kbIs = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Create Professional Account",
                style: textTheme(context).headlineSmall?.copyWith(
                    color: colorScheme(context).onSurface,
                    fontSize: 24,
                    fontWeight: FontWeight.w600),
              ),
              const SizedBox(
                height: 10,
              ),
              Text(
                "Ask information to manage professional account",
                style: textTheme(context).bodyLarge?.copyWith(
                    color: colorScheme(context).onSurface.withOpacity(0.8),
                    fontWeight: FontWeight.w700),
              ),
              const SizedBox(
                height: 15,
              ),
              CustomTextFormField(
                hint: 'Manager Name',
                autoValidateMode: AutovalidateMode.onUserInteraction,
                validator: (value) =>
                    Validation.fieldValidation(value, 'Manager Name'),
                borderRadius: 12,
                hintColor: colorScheme(context).onSurface.withOpacity(0.8),
                controller: mangerName,
                filled: true,
                fillColor: colorScheme(context).surface,
                borderColor: colorScheme(context).onSurface.withOpacity(.10),
                height: 70,
                focusBorderColor:
                    colorScheme(context).onSurface.withOpacity(.10),
                contentPadding:
                    const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
                isDense: true,
              ),
              const SizedBox(
                height: 10,
              ),
              CustomTextFormField(
                hint: 'Email',
                autoValidateMode: AutovalidateMode.onUserInteraction,
                validationType: ValidationType.email,
                borderRadius: 12,
                hintColor: colorScheme(context).onSurface.withOpacity(0.8),
                controller: email,
                filled: true,
                fillColor: colorScheme(context).surface,
                borderColor: colorScheme(context).onSurface.withOpacity(.10),
                height: 70,
                focusBorderColor:
                    colorScheme(context).onSurface.withOpacity(.10),
                contentPadding:
                    const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
                isDense: true,
              ),
              const SizedBox(
                height: 10,
              ),
              CustomTextFormField(
                hint: 'Company Name',
                autoValidateMode: AutovalidateMode.onUserInteraction,
                validator: (value) =>
                    Validation.fieldValidation(value, 'Compnay Name'),
                borderRadius: 12,
                hintColor: colorScheme(context).onSurface.withOpacity(0.8),
                controller: companyName,
                filled: true,
                fillColor: colorScheme(context).surface,
                borderColor: colorScheme(context).onSurface.withOpacity(.10),
                height: 70,
                focusBorderColor:
                    colorScheme(context).onSurface.withOpacity(.10),
                contentPadding:
                    const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
                isDense: true,
              ),
              const SizedBox(
                height: 10,
              ),
              CustomTextFormField(
                hint: 'Business Type',
                autoValidateMode: AutovalidateMode.onUserInteraction,
                validator: (value) =>
                    Validation.fieldValidation(value, 'Business Type'),
                borderRadius: 12,
                hintColor: colorScheme(context).onSurface.withOpacity(0.8),
                controller: businessType,
                filled: true,
                fillColor: colorScheme(context).surface,
                borderColor: colorScheme(context).onSurface.withOpacity(.10),
                height: 70,
                focusBorderColor:
                    colorScheme(context).onSurface.withOpacity(.10),
                contentPadding:
                    const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
                isDense: true,
              ),
              SizedBox(
                height: 10,
              ),
              CustomTextFormField(
                hint: 'Phone Number',
                autoValidateMode: AutovalidateMode.onUserInteraction,
                validationType: ValidationType.phoneNumber,
                borderRadius: 12,
                hintColor: colorScheme(context).onSurface.withOpacity(0.8),
                controller: phoneNo,
                filled: true,
                fillColor: colorScheme(context).surface,
                borderColor: colorScheme(context).onSurface.withOpacity(.10),
                height: 70,
                focusBorderColor:
                    colorScheme(context).onSurface.withOpacity(.10),
                contentPadding:
                    const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
                isDense: true,
              ),
              SizedBox(
                height: 10,
              ),
              CustomTextFormField(
                hint: 'Address',
                autoValidateMode: AutovalidateMode.onUserInteraction,
                validationType: ValidationType.address,
                borderRadius: 12,
                hintColor: colorScheme(context).onSurface.withOpacity(0.8),
                controller: address,
                filled: true,
                fillColor: colorScheme(context).surface,
                borderColor: colorScheme(context).onSurface.withOpacity(.10),
                height: 70,
                focusBorderColor:
                    colorScheme(context).onSurface.withOpacity(.10),
                contentPadding:
                    const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
                isDense: true,
              ),
              SizedBox(
                height: 10,
              ),
              CustomTextFormField(
                hint: 'KBIS',
                autoValidateMode: AutovalidateMode.onUserInteraction,
                validator: (value) => Validation.fieldValidation(value, 'KBIS'),
                borderRadius: 12,
                hintColor: colorScheme(context).onSurface.withOpacity(0.8),
                controller: kbIs,
                filled: true,
                fillColor: colorScheme(context).surface,
                borderColor: colorScheme(context).onSurface.withOpacity(.10),
                height: 70,
                focusBorderColor:
                    colorScheme(context).onSurface.withOpacity(.10),
                contentPadding:
                    const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
                isDense: true,
              ),
              SizedBox(
                height: 15,
              ),
              CustomButton(
                iconColor: colorScheme(context).secondary,
                arrowCircleColor: colorScheme(context).surface,
                text: 'Sign up',
                backgroundColor: colorScheme(context).secondary,
                onPressed: () {
                  if (_formKey.currentState?.validate() ?? false) {
                    final ResponsibleAuthController responsibleAuthController =
                        ResponsibleAuthController();
                    // responsibleAuthController.registerresponsible(
                    //   userid: ,
                    //   managerName: mangerName.text,
                    //   email: email.text,
                    //   companyName: companyName.text,
                    //   buinessType: businessType.text,
                    //   phonenumber: phoneNo.text,
                    //   address: address.text,
                    //   kbisnumber: kbIs.text,
                    //   onSuccess: (message) async {
                    //     showSnackbar(message: 'Sucess$message');
                    //   },
                    //   onError: (error) {
                    //     showSnackbar(message: error, isError: true);
                    //   },
                    // );
                    showGeneralDialog(
                        context: context,
                        barrierDismissible: true,
                        barrierLabel: MaterialLocalizations.of(context)
                            .modalBarrierDismissLabel,
                        barrierColor: Colors.black45,
                        transitionDuration: const Duration(milliseconds: 200),
                        pageBuilder: (BuildContext buildContext,
                            Animation animation, Animation secondaryAnimation) {
                          return Center(
                            child: Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                color: Colors.white,
                              ),
                              width: MediaQuery.of(context).size.width * 0.7,
                              height: MediaQuery.of(context).size.height * 0.3,
                              padding: EdgeInsets.all(20),
                              child: Column(children: [
                                Center(
                                  child: Text('Alert!',
                                      style: textTheme(context)
                                          .titleLarge
                                          ?.copyWith(
                                              color: colorScheme(context)
                                                  .onSurface,
                                              fontWeight: FontWeight.w600)),
                                ),
                                SizedBox(
                                  height: 20,
                                ),
                                Center(
                                  child: Text(
                                      'Your account is in preview, You’ll receive an email when you are eligible for this.',
                                      style: textTheme(context)
                                          .bodySmall
                                          ?.copyWith(
                                              color: colorScheme(context)
                                                  .onSurface,
                                              fontWeight: FontWeight.w400)),
                                ),
                                const SizedBox(height: 30),
                                SizedBox(
                                  width: size.width * 0.7,
                                  height: size.height * 0.07,
                                  child: ElevatedButton(
                                    onPressed: () {
                                      context.pushNamed(
                                          AppRoute.responsibleOtpCreateNewPin);
                                    },
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor:
                                          colorScheme(context).secondary,
                                      shape: RoundedRectangleBorder(
                                        borderRadius:
                                            BorderRadius.circular(30.0),
                                      ),
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        SizedBox(
                                          width: 20,
                                        ),
                                        Text('Done',
                                            style: textTheme(context)
                                                .bodySmall
                                                ?.copyWith(
                                                    color: colorScheme(context)
                                                        .surface,
                                                    fontWeight:
                                                        FontWeight.w600)),
                                        CircleAvatar(
                                          radius: 15,
                                          backgroundColor:
                                              colorScheme(context).surface,
                                          child: Icon(
                                            Icons.arrow_forward,
                                            color:
                                                colorScheme(context).secondary,
                                            size: 15.0,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ]),
                            ),
                          );
                        });
                  }
                },
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    'Already have an account?',
                    style: textTheme(context).labelLarge?.copyWith(
                        fontWeight: FontWeight.w400,
                        fontSize: 12,
                        color: colorScheme(context).onSurface.withOpacity(0.6)),
                  ),
                  SizedBox(
                    width: 2,
                  ),
                  TextButton(
                    onPressed: () {
                      context.pushNamed(AppRoute.responsiblesignInPage);
                    },
                    child: Text(
                      ' Login',
                      style: textTheme(context).labelLarge?.copyWith(
                          fontWeight: FontWeight.w400,
                          fontSize: 12,
                          color: colorScheme(context).secondary),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
