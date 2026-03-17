import 'package:flutter/material.dart';

class DailySummary extends StatelessWidget {

  final String steps;
  final String sleep;
  final String heartRate;
  final String fatigue;
  final String status;

  const DailySummary({
    super.key,
    required this.steps,
    required this.sleep,
    required this.heartRate,
    required this.fatigue,
    required this.status,
  });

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
              "Today's Health Summary",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [

                _summaryItem("Steps", steps),
                _summaryItem("Sleep", sleep),
                _summaryItem("Heart", heartRate),
                _summaryItem("Recovery", fatigue),

              ],
            ),

            const SizedBox(height: 10),

            Text(
              status,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            )

          ],
        ),
      ),
    );
  }

  Widget _summaryItem(String label, String value) {
    return Column(
      children: [

        Text(
          value,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),

        Text(label),

      ],
    );
  }

}