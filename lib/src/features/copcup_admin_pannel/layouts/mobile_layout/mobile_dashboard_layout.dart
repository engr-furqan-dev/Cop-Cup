import 'package:flutter/material.dart';
import 'dart:developer';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';
import 'package:flutter_application_copcup/src/common/widgets/custom_container.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/layouts/widget/card_widget.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/layouts/widget/circular_chart_widget.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/layouts/widget/graph_.dart';
import 'package:flutter_application_copcup/src/features/copcup_admin_pannel/layouts/widget/linear_graph.dart';

class MobileDashboardLayout extends StatelessWidget {
  const MobileDashboardLayout({super.key});

  @override
  Widget build(BuildContext context) {
    var m = MediaQuery.of(context).size;

    return Center(
        child: Container(
      height: m.height,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 10),
              Text(
                'Welcome to the Dashboard tablet',
                style: textTheme(context).titleMedium?.copyWith(
                      fontSize: m.width * 0.045,
                      fontWeight: FontWeight.w600,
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
                              fontSize: m.width * 0.04,
                              color: colorScheme(context).secondary,
                            ),
                      ),
                      TextSpan(
                        text: ' Total Amount',
                        style: textTheme(context).titleMedium?.copyWith(
                              fontSize: m.width * 0.025,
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
                        borderRadius: 100,
                        color: colorScheme(context).surface,
                        borderColor: colorScheme(context).secondary,
                        padding:
                            EdgeInsets.symmetric(vertical: 5, horizontal: 10),
                        child: Text(
                          'Sort by Amount',
                          style: textTheme(context).bodyMedium?.copyWith(
                              fontSize: m.width * 0.02,
                              fontWeight: FontWeight.w500,
                              color: colorScheme(context).secondary),
                        ),
                      ),
                    ),
                    CustomContainer(
                      borderRadius: 100,
                      color: colorScheme(context).secondary,
                      borderColor: colorScheme(context).secondary,
                      padding:
                          EdgeInsets.symmetric(vertical: 5, horizontal: 10),
                      child: Text(
                        'Sort by QTY',
                        style: textTheme(context).bodyMedium?.copyWith(
                            fontSize: m.width * 0.02,
                            fontWeight: FontWeight.w500,
                            color: colorScheme(context).surface),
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
                    StatusCardWidget(
                      width: m.width * 0.35,
                      amountTextSize: m.width * 0.03,
                      dayTextSize: m.width * 0.03,
                      lastAmountSize: m.width * 0.02,
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8.0),
                      child: StatusCardWidget(
                        width: m.width * 0.35,
                        day: 'Week',
                        amount: '\$3000',
                        onTap: () {},
                        amountTextSize: m.width * 0.03,
                        dayTextSize: m.width * 0.03,
                        lastAmountSize: m.width * 0.02,
                      ),
                    ),
                    StatusCardWidget(
                      width: m.width * 0.35,
                      day: 'Month',
                      amountTextSize: m.width * 0.03,
                      dayTextSize: m.width * 0.03,
                      lastAmountSize: m.width * 0.02,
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
              GraphWidget(
                amountAndTimeSize: m.width * 0.02,
                mainTextSize: m.width * 0.025,
              ),
              SizedBox(
                height: 10,
              ),
              Center(
                child: Text(
                  'Graphical Representation',
                  style: textTheme(context).titleMedium?.copyWith(
                        color: colorScheme(context).onSurface,
                        fontSize: m.width * 0.045,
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
                    height: m.height * 0.3,
                    width: m.width * 0.47,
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
                                fontSize: m.width * 0.025,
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
                                  fontSize: m.width * 0.022),
                            ),
                          ),
                        ),
                        Spacer(),
                        LinearGraph(
                          height: m.height * 0.22,
                        ),
                        Align(
                          alignment: Alignment.centerRight,
                          child: Padding(
                            padding:
                                const EdgeInsets.symmetric(horizontal: 15.0),
                            child: Padding(
                              padding:
                                  const EdgeInsets.symmetric(vertical: 5.0),
                              child: Text(
                                'Time',
                                style: textTheme(context).bodySmall?.copyWith(
                                    color: colorScheme(context)
                                        .onSurface
                                        .withOpacity(.5),

                                    // fontWeight: FontWeight.w600,
                                    fontSize: m.width * 0.022),
                              ),
                            ),
                          ),
                        )
                      ],
                    ),
                  ),
                  CustomContainer(
                    height: m.height * 0.3,
                    width: m.width * 0.47,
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
                                fontSize: m.width * 0.025,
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
                                  fontSize: m.width * 0.022),
                            ),
                          ),
                        ),
                        Spacer(),
                        CircularChartWidget(
                          height: m.height * 0.22,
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
                                  fontSize: m.width * 0.022),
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
      ),
    ));
  }
}
