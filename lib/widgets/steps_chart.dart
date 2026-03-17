import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class StepsChart extends StatelessWidget {

  const StepsChart({super.key});

  @override
  Widget build(BuildContext context) {

    return Card(
      elevation: 5,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),

      child: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            const Text(
              "Weekly Steps",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            SizedBox(
              height: 200,

              child: LineChart(

                LineChartData(

                  gridData: FlGridData(show: false),

                  titlesData: FlTitlesData(show: false),

                  borderData: FlBorderData(show: false),

                  lineBarsData: [

                    LineChartBarData(

                      spots: const [

                        FlSpot(0, 4000),
                        FlSpot(1, 5200),
                        FlSpot(2, 6800),
                        FlSpot(3, 7200),
                        FlSpot(4, 8100),
                        FlSpot(5, 9000),
                        FlSpot(6, 8300),

                      ],

                      isCurved: true,
                      color: Colors.blue,
                      barWidth: 4,

                      dotData: FlDotData(show: false),

                    )

                  ],

                ),

              ),

            ),

          ],

        ),

      ),

    );

  }

}