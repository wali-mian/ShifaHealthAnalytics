import 'package:flutter/material.dart';
import '../models/health_data.dart';
import '../services/api_services.dart';
import '../widgets/health_card.dart';
import '../widgets/steps_chart.dart';
import '../models/health_record.dart';
import '../widgets/fatigue_chart.dart';
import '../widgets/recovery_gauge.dart';
import '../widgets/daily_summary.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {

  List<HealthRecord> history = [];

  final TextEditingController stepsController = TextEditingController();
  final TextEditingController sleepController = TextEditingController();
  final TextEditingController heartController = TextEditingController();

  double fatigueScore = 0;
  bool loading = false;

  @override
  void initState() {
    super.initState();
    loadHistory();
  }

  /*
  SAVE HISTORY
  */
  Future<void> saveHistory() async {

    final prefs = await SharedPreferences.getInstance(); // ✅ FIX

    List<String> encoded =
        history.map((record) => jsonEncode({
          "steps": record.steps,
          "sleep": record.sleep,
          "heartRate": record.heartRate,
          "fatigue": record.fatigue,
          "timestamp": record.timestamp.toIso8601String(),
        })).toList();

    await prefs.setStringList("health_history", encoded);
  }

  /*
  LOAD HISTORY
  */
  Future<void> loadHistory() async {

    final prefs = await SharedPreferences.getInstance(); // ✅ FIX

    List<String>? stored = prefs.getStringList("health_history");

    if (stored == null) return;

    setState(() {
      history = stored.map((item) {

        final json = jsonDecode(item);

        return HealthRecord(
          steps: json["steps"],
          sleep: json["sleep"],
          heartRate: json["heartRate"],
          fatigue: json["fatigue"],
          timestamp: DateTime.parse(json["timestamp"]),
        );

      }).toList();
    });
  }

  /*
  WEEKLY FATIGUE
  */
  double getWeeklyAverageFatigue() {
    if (history.isEmpty) return 0;

    double total = 0;

    for (var record in history) {
      total += record.fatigue;
    }

    return total / history.length;
  }

  /*
  FATIGUE STATUS
  */
  String getFatigueStatus(double score) {

    if (score <= 20) return "Excellent Recovery";
    else if (score <= 40) return "Good";
    else if (score <= 60) return "Moderate Fatigue";
    else if (score <= 80) return "Tired";
    else return "Exhausted";
  }

  /*
  RUN PREDICTION
  */
  Future<void> runPrediction() async {

    if (stepsController.text.isEmpty ||
        sleepController.text.isEmpty ||
        heartController.text.isEmpty) {
      return;
    }

    setState(() {
      loading = true;
    });

    int steps = int.parse(stepsController.text);
    double sleep = double.parse(sleepController.text);
    int heart = int.parse(heartController.text);

    HealthData data = HealthData(
      steps: steps,
      sleepHours: sleep,
      heartRate: heart,
    );

    double result = await ApiService.predictFatigue(data);

    setState(() {
      fatigueScore = result;

      history.add(
        HealthRecord(
          steps: steps,
          sleep: sleep,
          heartRate: heart,
          fatigue: result,
          timestamp: DateTime.now(),
        ),
      );

      loading = false;
    });

    await saveHistory(); // ✅ FIX (await added)
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("Health Analytics Dashboard"),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [

            DailySummary(
              steps: stepsController.text.isEmpty ? "--" : stepsController.text,
              sleep: sleepController.text.isEmpty ? "--" : sleepController.text,
              heartRate: heartController.text.isEmpty ? "--" : heartController.text,
              fatigue: fatigueScore == 0 ? "--" : fatigueScore.toStringAsFixed(0),
              status: fatigueScore == 0 ? "--" : getFatigueStatus(fatigueScore),
            ),

            const SizedBox(height: 20),

            RecoveryGauge(
              score: fatigueScore,
              status: getFatigueStatus(fatigueScore),
            ),

            const SizedBox(height: 20),

            FatigueChart(history: history),

            const SizedBox(height: 20),

            const Text(
              "Prediction History",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),

            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: history.length,
              itemBuilder: (context, index) {

                final record = history[index];

                return Card(
                  child: ListTile(
                    leading: const Icon(Icons.analytics),
                    title: Text("Fatigue: ${record.fatigue.toStringAsFixed(2)}"),
                    subtitle: Text(
                      "Steps: ${record.steps} | Sleep: ${record.sleep} | HR: ${record.heartRate}"
                    ),
                  ),
                );
              },
            ),

            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    const Text(
                      "Weekly Recovery Insight",
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      "Average Fatigue: ${getWeeklyAverageFatigue().toStringAsFixed(1)} / 100",
                      style: const TextStyle(fontSize: 16),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 10),
            const StepsChart(),
            const SizedBox(height: 20),

            HealthCard(
              title: "Steps",
              value: stepsController.text.isEmpty
                  ? "--"
                  : "${stepsController.text} steps",
              icon: Icons.directions_walk,
              color: Colors.blue,
            ),

            const SizedBox(height: 15),

            HealthCard(
              title: "Sleep",
              value: sleepController.text.isEmpty
                  ? "--"
                  : "${sleepController.text} hrs",
              icon: Icons.bed,
              color: Colors.purple,
            ),

            const SizedBox(height: 15),

            HealthCard(
              title: "Heart Rate",
              value: heartController.text.isEmpty
                  ? "--"
                  : "${heartController.text} bpm",
              icon: Icons.favorite,
              color: Colors.red,
            ),

            const SizedBox(height: 15),

            HealthCard(
              title: "Fatigue Score",
              value: fatigueScore == 0
                  ? "--"
                  : "${fatigueScore.toStringAsFixed(0)} / 100\n${getFatigueStatus(fatigueScore)}",
              icon: Icons.analytics,
              color: fatigueScore <= 40
                  ? Colors.green
                  : fatigueScore <= 60
                      ? Colors.orange
                      : Colors.red,
            ),

            const SizedBox(height: 30),

            TextField(
              controller: stepsController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Steps Today",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: sleepController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Sleep Hours",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: heartController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Heart Rate",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 25),

            loading
                ? const CircularProgressIndicator()
                : ElevatedButton(
                    onPressed: runPrediction,
                    child: const Text("Predict Fatigue"),
                  ),

          ],
        ),
      ),
    );
  }
}