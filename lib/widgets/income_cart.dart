import 'dart:developer';

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class IncomeCart extends StatefulWidget {
  const IncomeCart({super.key});

  @override
  State<IncomeCart> createState() => _IncomeCartState();
}

class _IncomeCartState extends State<IncomeCart> {
  int touchedIndex = -1;
  @override
  Widget build(BuildContext context) {
    return PieChart(getPieChartData());
  }

  PieChartData getPieChartData() {
    return PieChartData(
      pieTouchData: PieTouchData(
        enabled: true,
        touchCallback: (p0, pieTouchResponse) {
          touchedIndex =
              pieTouchResponse?.touchedSection?.touchedSectionIndex ?? -1;
          setState(() {});
        },
      ),
      sectionsSpace: 0,
      sections: [
        PieChartSectionData(
          showTitle: false,
          radius: touchedIndex == 0 ? 50 : 40,
          value: 40,
          color: Colors.blue,
          title: '40%',
        ),
        PieChartSectionData(
          radius: touchedIndex == 1 ? 50 : 40,
          showTitle: false,
          value: 25,
          color: Colors.red,
          title: '25%',
        ),
        PieChartSectionData(
          showTitle: false,
          radius: touchedIndex == 2 ? 50 : 40,
          value: 20,
          color: Colors.green,
          title: '20%',
        ),
        PieChartSectionData(
          showTitle: false,
          radius: touchedIndex == 3 ? 50 : 40,
          value: 22,
          color: Colors.yellow,
          title: '22%',
        ),
      ],
    );
  }
}
