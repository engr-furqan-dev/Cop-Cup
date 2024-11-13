import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/app_images.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_application_copcup/src/routes/go_router.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import '../../../../common/widgets/custom_app_bar.dart';
import '../../../../common/widgets/custom_buton.dart';

class ReponsibleOtpSendMethod extends StatefulWidget {
  const ReponsibleOtpSendMethod({super.key});

  @override
  State<ReponsibleOtpSendMethod> createState() =>
      _ReponsibleOtpSendMethodState();
}

class _ReponsibleOtpSendMethodState extends State<ReponsibleOtpSendMethod> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: CustomAppBar(
          title: "Forget Password",
          onLeadingPressed: () {
            context.pop();
          },
        ),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(
              "Select which contact details should we use to reset your password",
              style: textTheme(context).bodyLarge?.copyWith(
                  color: colorScheme(context).onSurface.withOpacity(0.8),
                  fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 20),
            _contactOptions(
              onTap: () {
                context.pushNamed(AppRoute.responsibleotpVerificationEmailPage);
              },
              context: context,
              icon: Icons.email_outlined,
              title: 'Via Email',
              contact: 'priscilla.frank26@gmail.com',
            ),
            const SizedBox(height: 20),
            _contactOptions(
              onTap: () {
                context.pushNamed(AppRoute.responsiblOtpWithPhone);
              },
              context: context,
              icon: Icons.sms_outlined,
              title: 'Via SMS',
              contact: '(+1) 480-894-5529',
            ),
            const SizedBox(height: 150),
            CustomButton(
              iconColor: colorScheme(context).primary,
              arrowCircleColor: colorScheme(context).surface,
              text: 'Continue',
              backgroundColor: colorScheme(context).secondary,
              onPressed: () {},
            ),
          ]),
        ));
  }

  Widget _contactOptions({
    required BuildContext context,
    IconData? icon,
    String? title,
    String? contact,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 80,
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(29),
          border: Border.all(
              color: colorScheme(context).onSurface.withOpacity(0.15)),
        ),
        child: Row(
          children: [
            Container(
                height: 90,
                width: 60,
                decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                        color: colorScheme(context).secondary, width: 3)),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SvgPicture.asset(
                      height: 17,
                      width: 17,
                      AppIcons.emailIcon,
                      color: colorScheme(context).primary,
                    )
                  ],
                )),
            const SizedBox(width: 16),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title!,
                    style: textTheme(context).bodySmall?.copyWith(
                        color: colorScheme(context).onSurface.withOpacity(0.7),
                        fontWeight: FontWeight.w600)),
                const SizedBox(height: 4),
                Text(contact!,
                    style: textTheme(context).bodyLarge?.copyWith(
                        color: colorScheme(context).onSurface.withOpacity(0.9),
                        fontWeight: FontWeight.w400)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
