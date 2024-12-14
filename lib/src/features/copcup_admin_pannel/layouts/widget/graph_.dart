import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';

class GraphWidget extends StatelessWidget {
  final double? height;
  final String? trendText;
  final double? mainTextSize;
  final double? amountAndTimeSize;

  final String? amountText;
  const GraphWidget(
      {super.key,
      this.height,
      this.trendText,
      this.amountText,
      this.mainTextSize,
      this.amountAndTimeSize});

  @override
  Widget build(BuildContext context) {
    var m = MediaQuery.of(context).size;
    return Container(
      width: double.infinity,
      height: height ?? m.height * 0.3,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: Colors.grey.withOpacity(0.3))),
      child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                trendText ?? 'Revenue Comparison',
                style: TextStyle(
                    fontSize: mainTextSize ?? 12, fontWeight: FontWeight.w600),
              ),
              Text(
                amountText ?? 'Amount',
                style: textTheme(context).bodySmall?.copyWith(
                    color: colorScheme(context).onSurface.withOpacity(.5),
                    fontSize: amountAndTimeSize ?? m.width * 0.008),
              ),
              Expanded(
                child: BarChart(
                  BarChartData(
                    alignment: BarChartAlignment.spaceBetween,
                    maxY: 8.5, // Maximum y value for the bars
                    minY: 1, // Minimum y value for the bars
                    barGroups: [
                      BarChartGroupData(x: 0, barRods: [
                        BarChartRodData(
                          toY: 3,
                          color: Color(0xff0B19B7),
                          width: m.width * 0.027,
                          borderRadius: BorderRadius.circular(2),
                          backDrawRodData: BackgroundBarChartRodData(
                            show: true,
                            color: Color(0xffE4EAF0),
                            toY: 8,
                          ),
                        ),
                      ]),
                      BarChartGroupData(x: 1, barRods: [
                        BarChartRodData(
                          toY: 5,
                          color: Color(0xff0B19B7),
                          width: m.width * 0.027,
                          borderRadius: BorderRadius.circular(2),
                          backDrawRodData: BackgroundBarChartRodData(
                            show: true,
                            color: Color(0xffE4EAF0),
                            toY: 8,
                          ),
                        ),
                      ]),
                      BarChartGroupData(x: 2, barRods: [
                        BarChartRodData(
                          toY: 7,
                          color: Color(0xff0B19B7),
                          width: m.width * 0.027,
                          borderRadius: BorderRadius.circular(2),
                          backDrawRodData: BackgroundBarChartRodData(
                            show: true,
                            color: Color(0xffE4EAF0),
                            toY: 8,
                          ),
                        ),
                      ]),
                      BarChartGroupData(x: 3, barRods: [
                        BarChartRodData(
                          toY: 6,
                          color: Color(0xff0B19B7),
                          width: m.width * 0.027,
                          borderRadius: BorderRadius.circular(2),
                          backDrawRodData: BackgroundBarChartRodData(
                            show: true,
                            color: Color(0xffE4EAF0),
                            toY: 8,
                          ),
                        ),
                      ]),
                      BarChartGroupData(x: 4, barRods: [
                        BarChartRodData(
                          toY: 0,
                          color: Color(0xff0B19B7),
                          width: m.width * 0.027,
                          borderRadius: BorderRadius.circular(2),
                          backDrawRodData: BackgroundBarChartRodData(
                            show: true,
                            color: Color(0xffE4EAF0),
                            toY: 8,
                          ),
                        ),
                      ]),
                      BarChartGroupData(x: 5, barRods: [
                        BarChartRodData(
                          toY: 5,
                          color: Color(0xff0B19B7),
                          width: m.width * 0.027,
                          borderRadius: BorderRadius.circular(2),
                          backDrawRodData: BackgroundBarChartRodData(
                            show: true,
                            color: Color(0xffE4EAF0),
                            toY: 8,
                          ),
                        ),
                      ]),
                      BarChartGroupData(x: 6, barRods: [
                        BarChartRodData(
                          toY: 3,
                          color: Color(0xff0B19B7),
                          width: m.width * 0.027,
                          borderRadius: BorderRadius.circular(2),
                          backDrawRodData: BackgroundBarChartRodData(
                            show: true,
                            color: Color(0xffE4EAF0),
                            toY: 8,
                          ),
                        ),
                      ]),
                    ],
                    titlesData: FlTitlesData(show: false),
                    borderData: FlBorderData(
                        show: false,
                        border:
                            Border.all(color: Colors.grey.withOpacity(0.3))),
                    gridData: FlGridData(show: false),
                  ),
                ),
              ),
              Align(
                alignment: Alignment.centerRight,
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 2.0, vertical: 5),
                  child: Text(
                    'Time Period',
                    style: textTheme(context).bodySmall?.copyWith(
                        color: colorScheme(context).onSurface.withOpacity(.5),
                        fontSize: amountAndTimeSize ?? m.width * 0.006),
                  ),
                ),
              )
            ],
          )),
    );
  }
}
