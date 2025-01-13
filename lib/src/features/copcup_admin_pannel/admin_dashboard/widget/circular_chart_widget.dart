// import 'package:circular_chart_flutter/circular_chart_flutter.dart';
// import 'package:flutter/material.dart';

// class CircularChartWidget extends StatelessWidget {
//   final double? height;
//   CircularChartWidget({super.key, this.height});

//   @override
//   final GlobalKey<AnimatedCircularChartState> _chartKey =
//       new GlobalKey<AnimatedCircularChartState>();
//   List<CircularStackEntry> data = <CircularStackEntry>[
//     new CircularStackEntry(
//       <CircularSegmentEntry>[
//         new CircularSegmentEntry(
//             500.0, Color.fromARGB(255, 134, 142, 229).withOpacity(.08),
//             rankKey: 'Q1'),
//         new CircularSegmentEntry(1000.0, Color(0xff0B19B7).withOpacity(.5),
//             rankKey: 'Q2'),
//         new CircularSegmentEntry(2000.0, Color(0xff0B19B71A).withOpacity(.10),
//             rankKey: 'Q3'),
//       ],
//       rankKey: 'Quarterly Profits',
//     ),
//   ];
//   Widget build(BuildContext context) {
//     var m = MediaQuery.of(context).size;
//     return Center(
//       child: AnimatedCircularChart(
//         key: _chartKey,
//         size: Size(height ?? 240, height ?? 240),
//         initialChartData: data,
//         chartType: CircularChartType.Pie,
//       ),
//     );
//   }
// }
