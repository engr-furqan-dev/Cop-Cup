import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_application_copcup/src/common/utils/custom_snack_bar.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_app_bar.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_buton.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_textfield.dart';
import 'package:flutter_application_copcup/src/features/responsible/responsible_auth/responsible_auth_controller/responsible_auth_controller.dart';
import 'package:flutter_application_copcup/src/features/user/auth/controller/auth_controller.dart';
import 'package:flutter_application_copcup/src/routes/go_router.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import '../../../../../common/constants/app_images.dart';

class EmailChangePage extends StatefulWidget {
  const EmailChangePage({
    super.key,
  });

  @override
  State<EmailChangePage> createState() => EmailChangePageState();
}

class EmailChangePageState extends State<EmailChangePage> {
  final email = TextEditingController();
  final ResponsibleAuthController responsibleAuthController =
      ResponsibleAuthController();
  @override
  Widget build(BuildContext context) {
    final authcontroller = AuthController();
    return Scaffold(
      appBar: CustomAppBar(
        title: 'Email Change',
        onLeadingPressed: () {
          context.pop();
        },
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Enter Email to Change',
                style: textTheme(context).bodyLarge?.copyWith(
                    color: colorScheme(context).onSurface.withOpacity(0.8),
                    fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 20),
              CustomTextFormField(
                validationType: ValidationType.email,
                autoValidateMode: AutovalidateMode.onUserInteraction,
                hint: AppLocalizations.of(context)!.emailHint,
                borderRadius: 12,
                hintColor: colorScheme(context).onSurface.withOpacity(.5),
                controller: email,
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
                    AppIcons.emailIcon,
                    height: 15,
                  ),
                ),
                isDense: true,
              ),
              SizedBox(
                height: 70,
              ),
              CustomButton(
                  iconColor: colorScheme(context).primary,
                  arrowCircleColor: colorScheme(context).surface,
                  text: AppLocalizations.of(context)!.continueButton,
                  backgroundColor: colorScheme(context).secondary,
                  onPressed: () async {
                    await responsibleAuthController.changeEmail(
                        newEmail: email.text,
                        onSuccess: (message) {
                          context.pushNamed(AppRoute.changeEmailOtpVerifyPage);
                        },
                        onError: (error) {
                          showSnackbar(message: 'Please Enter Verified Email');
                        },
                        context: context);
                  }),
            ],
          ),
        ),
      ),
    );
  }
}
