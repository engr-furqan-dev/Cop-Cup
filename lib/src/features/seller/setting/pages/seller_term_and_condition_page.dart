import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_app_bar.dart';
import 'package:go_router/go_router.dart';

class SellerTermAndConditionPage extends StatelessWidget {
  const SellerTermAndConditionPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: 'Terms & Conditions',
        onLeadingPressed: () {
          context.pop();
        },
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'User Responsibilities',
                style: textTheme(context)
                    .titleMedium
                    ?.copyWith(color: colorScheme(context).onSurface),
              ),
              SizedBox(
                height: 10,
              ),
              Text(
                'Users are expected to engage with the app in a respectful and responsible manner. This includes maintaining the confidentiality of account credentials, reporting any suspicious activity, and adhering to community guidelines. Users must not engage in any behavior that disrupts the experience for others or violates any applicable laws',
                style: textTheme(context).titleMedium?.copyWith(
                    color: colorScheme(context).onSurface.withOpacity(.50),
                    fontSize: 14,
                    fontWeight: FontWeight.w400),
              ),
              SizedBox(
                height: 10,
              ),
              Text(
                'Conditions',
                style: textTheme(context)
                    .titleMedium
                    ?.copyWith(color: colorScheme(context).onSurface),
              ),
              SizedBox(
                height: 10,
              ),
              Text(
                'Users are expected to engage with the app in a respectful and responsible manner. This includes maintaining the confidentiality of account credentials, reporting any suspicious activity, and adhering to community guidelines. Users must not engage in any behavior that disrupts the experience for others or violates any applicable laws',
                style: textTheme(context).titleMedium?.copyWith(
                    color: colorScheme(context).onSurface.withOpacity(.50),
                    fontSize: 14,
                    fontWeight: FontWeight.w400),
              ),
              SizedBox(
                height: 10,
              ),
              Text(
                'User Responsibilities',
                style: textTheme(context)
                    .titleMedium
                    ?.copyWith(color: colorScheme(context).onSurface),
              ),
              SizedBox(
                height: 10,
              ),
              Text(
                'We prioritize your privacy and are committed to protecting your personal information. Our app collects data in accordance with our Privacy Policy, which details how we gather, use, and safeguard your information. By using the app, you consent to our data practices, including the use of cookies and tracking technologies to enhance your user experience.',
                style: textTheme(context).titleMedium?.copyWith(
                    color: colorScheme(context).onSurface.withOpacity(.50),
                    fontSize: 14,
                    fontWeight: FontWeight.w400),
              ),
              SizedBox(
                height: 30,
              )
            ],
          ),
        ),
      ),
    );
  }
}
