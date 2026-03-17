import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../models/health_record.dart';

class FatigueChart extends StatelessWidget {

  final List<HealthRecord> history;

  const FatigueChart({super.key, required this.history});

  @override
  Widget build(BuildContext context) {

    if (history.isEmpty) {
      return const Text("No data yet");
    }

    return SizedBox(
      height: 200,
      child: LineChart(

        LineChartData(

          lineBarsData: [

            LineChartBarData(
              spots: history.asMap().entries.map((entry) {

                int index = entry.key;
                double fatigue = entry.value.fatigue;

                return FlSpot(index.toDouble(), fatigue);

              }).toList(),

              isCurved: true,
              barWidth: 3,
              dotData: FlDotData(show: true),
            ),

          ],

          titlesData: FlTitlesData(
            leftTitles: AxisTitles(
              sideTitles: SideTitles(showTitles: true),
            ),
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(showTitles: true),
            ),
          ),

          borderData: FlBorderData(show: true),

        ),
      ),
    );
  }
}