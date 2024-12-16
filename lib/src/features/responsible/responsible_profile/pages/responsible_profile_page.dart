import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/app_images.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_application_copcup/src/common/constants/static_data.dart';
import 'package:flutter_application_copcup/src/features/user/profile/provider/user_data_provider.dart';

import 'package:flutter_application_copcup/src/routes/go_router.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class ResponsibleProfilePage extends StatefulWidget {
  const ResponsibleProfilePage({super.key});

  @override
  State<ResponsibleProfilePage> createState() => _ResponsibleProfilePageState();
}

class _ResponsibleProfilePageState extends State<ResponsibleProfilePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Consumer<UserDataProvider>(builder: (context, provider, child) {
          log(provider.user.toString());
          log('${StaticData.userId}');

          final user = provider.user;
          log(user.toString());
          log(user?.image.toString() ?? '');
          if (user == null) {
            return Center(child: CircularProgressIndicator());
          }
          return Stack(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Container(
                        height: 200,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          image: DecorationImage(
                            image: NetworkImage(
                              'https://images.unsplash.com/photo-1492684223066-81342ee5ff30?fm=jpg&q=60&w=3000&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8Mnx8ZXZlbnR8ZW58MHx8MHx8fDA%3D', // Replace with your image URL or asset
                            ),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      Positioned(
                        bottom: -40,
                        left: 20,
                        child: Stack(
                          alignment: Alignment.bottomRight,
                          children: [
                            CircleAvatar(
                              radius: 45,
                              backgroundColor: Colors.white,
                              child: CircleAvatar(
                                radius: 42,
                                backgroundImage: NetworkImage(
                                  user.image ?? '',
                                ),
                              ),
                            ),
                            Positioned(
                              bottom: 0,
                              right: 0,
                              child: GestureDetector(
                                onTap: () {},
                                child: Container(
                                  padding: EdgeInsets.all(6),
                                  decoration: BoxDecoration(
                                    border: Border.all(
                                        color: colorScheme(context).primary,
                                        width: 4),
                                    borderRadius: BorderRadius.circular(12),
                                    color: colorScheme(context).surface,
                                  ),
                                  child: Icon(Icons.photo_outlined,
                                      color: colorScheme(context).primary,
                                      size: 20),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 30),
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          user.name ?? 'Cop Cup',
                          style: textTheme(context).headlineMedium?.copyWith(
                              color: colorScheme(context).onSurface,
                              fontSize: 24,
                              fontWeight: FontWeight.w600),
                        ),
                        Text(
                          user.email ?? 'Copcup@123gmail.com',
                          style: textTheme(context).labelMedium?.copyWith(
                              color: colorScheme(context).onSurface,
                              fontWeight: FontWeight.w500),
                        ),
                        SizedBox(height: 10),
                        ElevatedButton(
                          onPressed: () {},
                          child: Text(
                            'Disconnect',
                            style: textTheme(context).labelMedium?.copyWith(
                                color: colorScheme(context).surface,
                                fontWeight: FontWeight.w500),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: colorScheme(context).secondary,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                            ),
                          ),
                        ),
                        SizedBox(height: 30),
                        buildMenuItem(
                          AppIcons.profileInActiveIcon,
                          'Manage Accounts',
                          () {
                            context
                                .pushNamed(AppRoute.responsibleManageAccount);
                          },
                        ),
                        buildMenuItem(
                          AppIcons.boxIcon,
                          'Modify the establishment',
                          () {
                            context.pushNamed(AppRoute.editSellerPage);
                          },
                        ),
                        buildMenuItem(
                          AppIcons.boxIcon,
                          'All Delivery Charges',
                          () {
                            context.pushNamed(AppRoute.allDeliveryCharges);
                          },
                        ),
                        buildMenuItem(
                          AppIcons.boxIcon,
                          'Manage Events',
                          () {
                            context.pushNamed(AppRoute.allEventsPage);
                          },
                        ),
                        buildMenuItem(
                          AppIcons.salesIcon,
                          'Sales report',
                          () {
                            context.pushNamed(AppRoute.responsibleSalesReport);
                          },
                        ),
                        // buildMenuItem(
                        //   AppIcons.circleQuestionIcon,
                        //   'Setting',
                        //   () {},
                        // ),
                        // buildMenuItem(
                        //   AppIcons.circleQuestionIcon,
                        //   'Payement Methods',
                        //   () {
                        //     context.pushNamed(AppRoute.addPaymentPage);
                        //   },
                        // ),
                        // buildMenuItem(
                        //   AppIcons.masterCardIcon,
                        //   'Transfer Money',
                        //   () {
                        //     context.pushNamed(AppRoute.moneyTransferPage);
                        //   },
                        // ),
                        buildMenuItem(
                          AppIcons.boxIcon,
                          'Orders',
                          () {
                            context.pushNamed(AppRoute.responsibleOrderPage);
                          },
                        ),
                        buildMenuItem(
                          AppIcons.boxIcon,
                          'Add Events',
                          () {
                            context.pushNamed(AppRoute.addEventsPage);
                          },
                        ),
                        buildMenuItem(
                          AppIcons.boxIcon,
                          'Add Seller Bank Account',
                          () {
                            context.pushNamed(AppRoute.createSellerBankAccount);
                          },
                        ),
                        buildMenuItem(
                          AppIcons.clipCircle,
                          'Add Event Catagory',
                          () {
                            context.pushNamed(AppRoute.allEventCatagories);
                          },
                        ),
                        SizedBox(height: 20),
                        // GestureDetector(
                        //   onTap: () {},
                        //   child: Row(
                        //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        //     crossAxisAlignment: CrossAxisAlignment.start,
                        //     children: [
                        //       Padding(
                        //         padding: const EdgeInsets.only(left: 16),
                        //         child: SvgPicture.asset(
                        //           AppIcons.languageXaIcon,
                        //           height: 14,
                        //           width: 14,
                        //           color: colorScheme(context).onSurface,
                        //         ),
                        //       ),
                        //       Padding(
                        //         padding: const EdgeInsets.only(right: 90),
                        //         child: Text(
                        //           'Language',
                        //           style: textTheme(context).bodyLarge?.copyWith(
                        //               color: colorScheme(context).onSurface,
                        //               fontWeight: FontWeight.w700),
                        //         ),
                        //       ),
                        //       Padding(
                        //         padding: const EdgeInsets.only(right: 30),
                        //         child: Text(
                        //           'English (US)',
                        //           style: TextStyle(color: Colors.blue),
                        //         ),
                        //       ),
                        //     ],
                        //   ),
                        // ),
                      ],
                    ),
                  )
                ],
              ),
            ],
          );
        }),
        // }),
      ),
    );
  }

  Widget buildMenuItem(
      String imageSvg, String title, final VoidCallback onTap) {
    return ListTile(
      leading: SvgPicture.asset(
        imageSvg,
        height: 14,
        width: 14,
        color: colorScheme(context).onSurface,
      ),
      title: Text(
        title,
        style: textTheme(context).bodyLarge?.copyWith(
            color: colorScheme(context).onSurface, fontWeight: FontWeight.w700),
      ),
      trailing: Icon(Icons.chevron_right),
      onTap: onTap,
    );
  }
}
