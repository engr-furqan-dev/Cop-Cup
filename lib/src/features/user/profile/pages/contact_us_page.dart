import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/app_images.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_application_copcup/src/common/utils/custom_snack_bar.dart';
import 'package:flutter_application_copcup/src/common/utils/validations.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_app_bar.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_buton.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_textfield.dart';
import 'package:flutter_application_copcup/src/features/seller/contact_us/controller/contact_us_controller.dart';
import 'package:flutter_application_copcup/src/routes/go_router.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:loader_overlay/loader_overlay.dart';
import 'package:provider/provider.dart';

class ContactUsPage extends StatelessWidget {
  const ContactUsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final name = TextEditingController();
    final email = TextEditingController();
    final message = TextEditingController();
    final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
    return Scaffold(
        appBar: CustomAppBar(
          title: AppLocalizations.of(context)!.contactUsTitle,
          onLeadingPressed: () {
            context.pop();
          },
        ),
        body: Padding(
            padding: const EdgeInsets.all(16.0),
            child: SingleChildScrollView(
                child: Form(
              key: _formKey,
              child: Column(children: [
                Center(
                  child: Stack(children: [
                    Container(
                      height: 115,
                      width: 140,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                            color: colorScheme(context)
                                .onSurface
                                .withOpacity(0.1)),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          CircleAvatar(
                            radius: 50,
                            backgroundColor: colorScheme(context).primary,
                            child: SvgPicture.asset(
                              AppIcons.contactUsIcon,
                              height: 40,
                              width: 40,
                            ),
                          ),
                        ],
                      ),
                    )
                  ]),
                ),
                SizedBox(
                  height: 30,
                ),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "Name",
                    style: textTheme(context).titleSmall?.copyWith(
                        color: colorScheme(context).onSurface,
                        fontWeight: FontWeight.w500),
                  ),
                ),
                const SizedBox(
                  height: 20,
                ),
                CustomTextFormField(
                  hint: AppLocalizations.of(context)!.nameHint,
                  autoValidateMode: AutovalidateMode.onUserInteraction,
                  validationType: ValidationType.name,
                  borderRadius: 12,
                  hintColor: colorScheme(context).onSurface.withOpacity(0.8),
                  controller: name,
                  filled: true,
                  fillColor: colorScheme(context).surface,
                  borderColor: colorScheme(context).onSurface.withOpacity(.10),
                  height: 60,
                  focusBorderColor:
                      colorScheme(context).onSurface.withOpacity(.10),
                  contentPadding:
                      const EdgeInsets.symmetric(vertical: 23, horizontal: 10),
                  isDense: true,
                ),
                SizedBox(
                  height: 20,
                ),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    AppLocalizations.of(context)!.emailHint,
                    style: textTheme(context).titleSmall?.copyWith(
                        color: colorScheme(context).onSurface,
                        fontWeight: FontWeight.w500),
                  ),
                ),
                const SizedBox(
                  height: 20,
                ),
                CustomTextFormField(
                  hint: AppLocalizations.of(context)!.emailHint,
                  autoValidateMode: AutovalidateMode.onUserInteraction,
                  validationType: ValidationType.email,
                  borderRadius: 12,
                  hintColor: colorScheme(context).onSurface.withOpacity(0.8),
                  controller: email,
                  filled: true,
                  fillColor: colorScheme(context).surface,
                  borderColor: colorScheme(context).onSurface.withOpacity(.10),
                  height: 60,
                  focusBorderColor:
                      colorScheme(context).onSurface.withOpacity(.10),
                  contentPadding:
                      const EdgeInsets.symmetric(vertical: 23, horizontal: 10),
                  isDense: true,
                ),
                SizedBox(
                  height: 20,
                ),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    AppLocalizations.of(context)!.messageFieldLabel,
                    style: textTheme(context).titleSmall?.copyWith(
                        color: colorScheme(context).onSurface,
                        fontWeight: FontWeight.w500),
                  ),
                ),
                const SizedBox(
                  height: 20,
                ),
                CustomTextFormField(
                  hint: AppLocalizations.of(context)!.enter_message_hint,
                  autoValidateMode: AutovalidateMode.onUserInteraction,
                  validator: (value) =>
                      Validation.fieldValidation(value, 'Message'),
                  borderRadius: 12,
                  hintColor: colorScheme(context).onSurface.withOpacity(0.8),
                  controller: message,
                  filled: true,
                  fillColor: colorScheme(context).surface,
                  borderColor: colorScheme(context).onSurface.withOpacity(.10),
                  height: 60,
                  focusBorderColor:
                      colorScheme(context).onSurface.withOpacity(.10),
                  contentPadding:
                      const EdgeInsets.symmetric(vertical: 23, horizontal: 10),
                  isDense: true,
                  maxline: 7,
                ),
                SizedBox(
                  height: 40,
                ),
                Consumer<ContactUsController>(
                  builder: (context, provider, child) => CustomButton(
                    iconColor: colorScheme(context).primary,
                    arrowCircleColor: colorScheme(context).surface,
                    text: AppLocalizations.of(context)!.submitButton,
                    backgroundColor: colorScheme(context).primary,
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        final overlay = context.loaderOverlay;

                        overlay.show();

                        provider.contactUs(
                          name: name.text,
                          email: email.text,
                          message: message.text,
                          onSuccess: (message) async {
                            overlay.hide();
                            showSnackbar(message: 'Sucess$message');
                            context.pushNamed(AppRoute.userBottomNavBar);
                          },
                          onError: (error) {
                            showSnackbar(message: error, isError: true);
                          },
                        );
                      }
                    },
                  ),
                ),
              ]),
            ))));
  }
}
