import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class DetailedIncomChart extends StatefulWidget {
  const DetailedIncomChart({super.key});

  @override
  State<DetailedIncomChart> createState() => _DetailedIncomChartState();
}

class _DetailedIncomChartState extends State<DetailedIncomChart> {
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
          titlePositionPercentageOffset: touchedIndex == 0 ? 1.4 : null,
          titleStyle: touchedIndex != 0
              ? const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                )
              : null,
          radius: touchedIndex == 0 ? 50 : 40,
          value: 40,
          color: Colors.blue,
          title: touchedIndex == 0 ? 'Design service' : '40%',
        ),
        PieChartSectionData(
          titlePositionPercentageOffset: touchedIndex == 1 ? 1.4 : null,
          titleStyle: touchedIndex != 1
              ? const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                )
              : const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                  fontSize: 10,
                ),
          radius: touchedIndex == 1 ? 50 : 40,

          value: 25,
          color: Colors.red,
          title: touchedIndex == 1 ? 'Design product' : '25%',
        ),
        PieChartSectionData(
          titlePositionPercentageOffset: touchedIndex == 2 ? 1.4 : null,
          titleStyle: touchedIndex != 2
              ? const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                )
              : null,
          radius: touchedIndex == 2 ? 50 : 40,
          value: 20,
          color: Colors.green,
          title: touchedIndex == 2 ? 'Design marketing' : '20%',
        ),
        PieChartSectionData(
          titlePositionPercentageOffset: touchedIndex == 3 ? 1.8 : null,
          titleStyle: touchedIndex != 3
              ? const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                )
              : null,
          radius: touchedIndex == 3 ? 50 : 40,
          value: 22,
          color: Colors.yellow,
          title: touchedIndex == 3 ? 'Design sales' : '22%',
        ),
      ],
    );
  }
}
