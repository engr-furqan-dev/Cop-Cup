import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/app_images.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_application_copcup/src/common/constants/static_data.dart';
import 'package:flutter_application_copcup/src/common/utils/shared_preference_helper.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_buton.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_container.dart';
import 'package:flutter_application_copcup/src/routes/go_router.dart';
import 'package:go_router/go_router.dart';

import '../../user/auth/widgets/custom_sigi_in_button.dart';

class SigInMethodSelectionPage extends StatelessWidget {
  const SigInMethodSelectionPage({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Text(
                'Let’s Get Started',
                textAlign: TextAlign.center,
                style: textTheme(context).headlineSmall?.copyWith(
                    color: colorScheme(context).onSurface,
                    fontSize: size.width * 0.06,
                    fontWeight: FontWeight.w600),
              ),
            ),
            const SizedBox(height: 10),
            Center(
              child: Text(
                'Let’s dive into your account!',
                textAlign: TextAlign.center,
                style: textTheme(context).bodyLarge?.copyWith(
                    color: colorScheme(context).onSurface.withOpacity(0.8),
                    fontWeight: FontWeight.w500),
              ),
            ),
            const SizedBox(height: 20),
            Center(
              child: Image.asset(
                AppImages.vectorImage,
                height: size.height * 0.3,
                width: size.width * 0.6,
                fit: BoxFit.contain,
              ),
            ),
            const SizedBox(height: 20),
            CustomSigInButton(
              svgIconPath: AppIcons.googleIcon,
              text: 'Continue with Google',
              onPressed: () {},
            ),
            const SizedBox(height: 10),
            CustomSigInButton(
              svgIconPath: AppIcons.appleIcon,
              text: 'Continue with Apple',
              onPressed: () {},
            ),
            const SizedBox(height: 20),
            CustomButton(
              iconColor: colorScheme(context).primary,
              arrowCircleColor: colorScheme(context).surface,
              text: 'Sign up',
              backgroundColor: colorScheme(context).primary,
              onPressed: () {
                showModalBottomSheet(
                  context: context,
                  builder: (context) => Container(
                    height: MediaQuery.of(context).size.height * 0.5,
                    width: double.infinity,
                    decoration: BoxDecoration(
                        color: colorScheme(context).surface,
                        borderRadius:
                            BorderRadius.vertical(top: Radius.circular(30))),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 15.0),
                      child: Column(
                        children: [
                          SizedBox(
                            height: 20,
                          ),
                          Text(
                            'Choose Registeration Type',
                            style: textTheme(context).headlineMedium?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                          ),
                          SizedBox(
                            height: 20,
                          ),
                          selectedSignupRoleBottomSheet(
                              context: context,
                              text: 'User',
                              onTap: () {
                                SharedPrefHelper.saveBool(isUserText, true);
                                StaticData.isUser = false;
                                context.pushNamed(
                                  AppRoute.signUpPage,
                                  extra: {
                                    "role": "user",
                                  },
                                );
                              }),
                          SizedBox(
                            height: 15,
                          ),
                          selectedSignupRoleBottomSheet(
                              context: context,
                              text: 'Seller',
                              onTap: () {
                                SharedPrefHelper.saveBool(isSellerText, true);
                                StaticData.isSeller = true;

                                context.pushNamed(AppRoute.sellerSignIn,
                                    extra: {"role": "seller"});
                              }),
                          SizedBox(
                            height: 15,
                          ),
                          selectedSignupRoleBottomSheet(
                              context: context,
                              text: 'Professional',
                              onTap: () {
                                SharedPrefHelper.saveBool(isUserText, false);
                                StaticData.isUser = false;
                                SharedPrefHelper.saveBool(isSellerText, false);
                                StaticData.isSeller = false;
                                context.pushNamed(
                                    AppRoute.ProfessionalSignUpPage,
                                    extra: {"role": "professional"});
                              }),
                          SizedBox(
                            height: 15,
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              height: size.height * 0.09,
              child: ElevatedButton(
                onPressed: () {
                  showModalBottomSheet(
                    context: context,
                    builder: (context) => Container(
                      height: MediaQuery.of(context).size.height * 0.5,
                      width: double.infinity,
                      decoration: BoxDecoration(
                          color: colorScheme(context).surface,
                          borderRadius:
                              BorderRadius.vertical(top: Radius.circular(30))),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 15.0),
                        child: Column(
                          children: [
                            SizedBox(
                              height: 20,
                            ),
                            Text(
                              'Choose Account Type',
                              style:
                                  textTheme(context).headlineMedium?.copyWith(
                                        fontWeight: FontWeight.bold,
                                      ),
                            ),
                            SizedBox(
                              height: 20,
                            ),
                            selectedRoleBottomSheet(
                                context: context,
                                text: 'User',
                                onTap: () {
                                  SharedPrefHelper.saveBool(isUserText, true);
                                  StaticData.isUser = false;
                                  context.pushNamed(
                                    AppRoute.signInPage,
                                    extra: {
                                      "role": "user",
                                    },
                                  );
                                }),
                            SizedBox(
                              height: 15,
                            ),
                            selectedRoleBottomSheet(
                                context: context,
                                text: 'Seller',
                                onTap: () {
                                  SharedPrefHelper.saveBool(isSellerText, true);
                                  StaticData.isSeller = true;

                                  context.pushNamed(AppRoute.sellerSignIn,
                                      extra: {"role": "seller"});
                                }),
                            SizedBox(
                              height: 15,
                            ),
                            selectedRoleBottomSheet(
                                context: context,
                                text: 'Responsible',
                                onTap: () {
                                  SharedPrefHelper.saveBool(isUserText, false);
                                  StaticData.isUser = false;
                                  SharedPrefHelper.saveBool(
                                      isSellerText, false);
                                  StaticData.isSeller = false;
                                  context.pushNamed(
                                      AppRoute.responsiblesignInPage,
                                      extra: {"role": "professional"});
                                }),
                            SizedBox(
                              height: 15,
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: colorScheme(context).surface,
                  shape: RoundedRectangleBorder(
                    side: BorderSide(color: colorScheme(context).primary),
                    borderRadius: BorderRadius.circular(30.0),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const SizedBox(width: 40),
                    Text(
                      'Login',
                      style: textTheme(context).titleMedium?.copyWith(
                          color: colorScheme(context).primary,
                          fontWeight: FontWeight.w600),
                    ),
                    CircleAvatar(
                      radius: 23,
                      backgroundColor: colorScheme(context).primary,
                      child: Icon(
                        Icons.arrow_forward,
                        color: colorScheme(context).surface,
                        size: 24.0,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget selectedRoleBottomSheet(
      {required BuildContext context,
      required String text,
      required void Function()? onTap}) {
    return CustomContainer(
      onTap: onTap,
      borderRadius: 15,
      padding: EdgeInsets.symmetric(vertical: 20),
      color: colorScheme(context).surface,
      boxShadow: [
        BoxShadow(
            offset: Offset(0, 4),
            blurRadius: 25,
            color: colorScheme(context).onSurface.withOpacity(0.1))
      ],
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10.0),
        child: Row(
          children: [
            Text(
              text,
              style: textTheme(context)
                  .headlineMedium
                  ?.copyWith(fontWeight: FontWeight.w600, fontSize: 16),
            ),
            Spacer(),
            Icon(
              Icons.arrow_forward_ios_outlined,
              color: colorScheme(context).onSurface.withOpacity(.4),
              size: 20,
            )
          ],
        ),
      ),
    );
  }

  Widget selectedSignupRoleBottomSheet(
      {required BuildContext context,
      required String text,
      required void Function()? onTap}) {
    return CustomContainer(
      onTap: onTap,
      borderRadius: 15,
      padding: EdgeInsets.symmetric(vertical: 20),
      color: colorScheme(context).surface,
      boxShadow: [
        BoxShadow(
            offset: Offset(0, 4),
            blurRadius: 25,
            color: colorScheme(context).onSurface.withOpacity(0.1))
      ],
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10.0),
        child: Row(
          children: [
            Text(
              text,
              style: textTheme(context)
                  .headlineMedium
                  ?.copyWith(fontWeight: FontWeight.w600, fontSize: 16),
            ),
            Spacer(),
            Icon(
              Icons.arrow_forward_ios_outlined,
              color: colorScheme(context).onSurface.withOpacity(.4),
              size: 20,
            )
          ],
        ),
      ),
    );
  }
}
