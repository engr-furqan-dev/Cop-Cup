import 'package:flutter/material.dart';
import 'dart:developer';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_application_copcup/src/common/constants/static_data.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_container.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/admin_dashboard/widget/card_widget.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/admin_dashboard/widget/circular_chart_widget.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/admin_dashboard/widget/graph_.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/admin_dashboard/widget/linear_graph.dart';
// import 'dart:html' as html;

import 'package:flutter_application_copcup/src/routes/go_router.dart';
import 'package:go_router/go_router.dart';

class DesktopDashboardPage extends StatefulWidget {
  const DesktopDashboardPage({super.key});

  @override
  State<DesktopDashboardPage> createState() => _DesktopDashboardPageState();
}

class _DesktopDashboardPageState extends State<DesktopDashboardPage> {
  // Future<void> checkLoginStatus() async {
  //   // Check in localStorage for the saved access token and user ID (web-specific)
  //   String? accessToken = html.window.localStorage['accessToken'];
  //   String? userId = html.window.localStorage['userId'];

  //   if (accessToken != null && userId != null) {
  //     StaticData.isLoggedIn = true;
  //     StaticData.accessToken = accessToken;
  //     StaticData.userId = int.parse(userId);

  //     // Navigate to the dashboard or main page if already logged in
  //     context.pushNamed(AppRoute.adminDashboard);
  //   } else {
  //     // If not logged in, stay on the OTP or login page
  //     StaticData.isLoggedIn = false;
  //   }
  // }

  // @override
  // void initState() {
  //   // TODO: implement initState
  //   super.initState();
  // }

  @override
  Widget build(BuildContext context) {
    var m = MediaQuery.of(context).size;

    return Container(
      // color: Colors.amber,
      width: m.width * 0.82,
      height: m.height,
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Welcome to the Dashboard',
              style: textTheme(context).titleMedium?.copyWith(
                    fontSize: m.width * 0.025,
                    color: colorScheme(context).onSurface,
                  ),
            ),
            Padding(
              padding: EdgeInsets.only(
                right: m.width * 0.011,
              ),
              child: Row(
                children: [
                  RichText(
                      text: TextSpan(children: [
                    TextSpan(
                      text: '\$25,000',
                      style: textTheme(context).titleMedium?.copyWith(
                            fontSize: m.width * 0.02,
                            color: colorScheme(context).secondary,
                          ),
                    ),
                    TextSpan(
                      text: ' Total Amount',
                      style: textTheme(context).titleMedium?.copyWith(
                            fontSize: m.width * 0.012,
                            color: colorScheme(context).onSurface,
                          ),
                    )
                  ])),
                  Spacer(),
                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: m.width * 0.01,
                    ),
                    child: CustomContainer(
                      width: m.width * 0.13,
                      borderRadius: 100,
                      color: colorScheme(context).surface,
                      borderColor: colorScheme(context).secondary,
                      padding: EdgeInsets.symmetric(vertical: 5),
                      child: Center(
                        child: Text(
                          'Sort by Amount',
                          style: textTheme(context).bodyMedium?.copyWith(
                              fontSize: m.width * 0.012,
                              fontWeight: FontWeight.w500,
                              color: colorScheme(context).secondary),
                        ),
                      ),
                    ),
                  ),
                  CustomContainer(
                    width: m.width * 0.13,
                    borderRadius: 100,
                    color: colorScheme(context).secondary,
                    borderColor: colorScheme(context).secondary,
                    padding: EdgeInsets.symmetric(vertical: 5),
                    child: Center(
                      child: Text(
                        'Sort by QTY',
                        style: textTheme(context).bodyMedium?.copyWith(
                            fontSize: m.width * 0.012,
                            fontWeight: FontWeight.w500,
                            color: colorScheme(context).surface),
                      ),
                    ),
                  ),
                  // SizedBox(
                  //   width: m.width * 0.01,
                  // ),
                ],
              ),
            ),
            SizedBox(
              height: 10,
            ),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  StatusCardWidget(),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    child: StatusCardWidget(
                      day: 'Week',
                      amount: '\$3000',
                      onTap: () {},
                    ),
                  ),
                  StatusCardWidget(
                    day: 'Month',
                    amount: '\$1200',
                    onTap: () {},
                    lastAmount: '+\$800',
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 10,
            ),
            GraphWidget(),
            SizedBox(
              height: 10,
            ),
            Center(
              child: Text(
                'Graphical Representation',
                style: textTheme(context).titleMedium?.copyWith(
                      color: colorScheme(context).onSurface,
                      fontSize: m.width * 0.02,
                    ),
              ),
            ),
            SizedBox(
              height: 10,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CustomContainer(
                  height: m.height * 0.42,
                  width: m.width * 0.4,
                  color: colorScheme(context).surface,
                  borderRadius: 8,
                  borderColor: colorScheme(context).onSurface.withOpacity(.1),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        height: 10,
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10.0),
                        child: Text(
                          'Revenue Comparison',
                          style: TextStyle(
                              fontSize: m.width * 0.01,
                              fontWeight: FontWeight.w600),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10.0),
                        child: GestureDetector(
                          onTap: () {
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => CircularChartWidget(),
                                ));
                            log('message');
                          },
                          child: Text(
                            'Amount',
                            style: textTheme(context).bodySmall?.copyWith(
                                color: colorScheme(context)
                                    .onSurface
                                    .withOpacity(.5),
                                fontSize: m.width * 0.008),
                          ),
                        ),
                      ),
                      Spacer(),
                      LinearGraph(
                        height: m.height * 0.28,
                      ),
                      Align(
                        alignment: Alignment.centerRight,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 15.0),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(vertical: 5.0),
                            child: Text(
                              'Time',
                              style: textTheme(context).bodySmall?.copyWith(
                                  color: colorScheme(context)
                                      .onSurface
                                      .withOpacity(.5),

                                  // fontWeight: FontWeight.w600,
                                  fontSize: m.width * 0.008),
                            ),
                          ),
                        ),
                      )
                    ],
                  ),
                ),
                CustomContainer(
                  height: m.height * 0.42,
                  width: m.width * 0.4,
                  color: colorScheme(context).surface,
                  borderRadius: 8,
                  borderColor: colorScheme(context).onSurface.withOpacity(.1),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        height: 10,
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10.0),
                        child: Text(
                          'Distribution by Establishment',
                          style: TextStyle(
                              fontSize: m.width * 0.01,
                              fontWeight: FontWeight.w600),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10.0),
                        child: GestureDetector(
                          onTap: () {
                            // Navigator.push(
                            //     context,
                            //     MaterialPageRoute(
                            //       builder: (context) =>
                            //           CircularChartWidget(),
                            //     ));
                            log('message');
                          },
                          child: Text(
                            'Amount',
                            style: textTheme(context).bodySmall?.copyWith(
                                color: colorScheme(context)
                                    .onSurface
                                    .withOpacity(.5),
                                fontSize: m.width * 0.008),
                          ),
                        ),
                      ),
                      Spacer(),
                      CircularChartWidget(
                        height: m.height * 0.28,
                      ),
                      Align(
                        alignment: Alignment.centerRight,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 15.0, vertical: 5),
                          child: Text(
                            'Establishment',
                            style: textTheme(context).bodySmall?.copyWith(
                                color: colorScheme(context)
                                    .onSurface
                                    .withOpacity(.5),
                                fontSize: m.width * 0.008),
                          ),
                        ),
                      )
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(
              height: 50,
            ),
          ],
        ),
      ),
    );
  }
}
