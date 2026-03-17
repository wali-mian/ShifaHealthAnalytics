import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_gauges/gauges.dart';

class RecoveryGauge extends StatelessWidget {

  final double score;
  final String status;

  const RecoveryGauge({
    super.key,
    required this.score,
    required this.status,
  });

  @override
  Widget build(BuildContext context) {

    return Card(
      elevation: 5,
      child: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [

            const Text(
              "Recovery",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            SizedBox(
              height: 200,
              child: SfRadialGauge(

                axes: [

                  RadialAxis(
                    minimum: 0,
                    maximum: 100,

                    ranges: [

                      GaugeRange(
                        startValue: 0,
                        endValue: 40,
                        color: Colors.green,
                      ),

                      GaugeRange(
                        startValue: 40,
                        endValue: 60,
                        color: Colors.orange,
                      ),

                      GaugeRange(
                        startValue: 60,
                        endValue: 100,
                        color: Colors.red,
                      ),
                    ],

                    pointers: [
                      NeedlePointer(value: score)
                    ],

                    annotations: [
                      GaugeAnnotation(
                        widget: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [

                            Text(
                              score.toStringAsFixed(0),
                              style: const TextStyle(
                                fontSize: 28,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            Text(status),

                          ],
                        ),
                        angle: 90,
                        positionFactor: 0.5,
                      )
                    ],
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}