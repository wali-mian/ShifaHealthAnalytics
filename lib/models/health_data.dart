class HealthData {
  final int steps;
  final double sleepHours;
  final int heartRate;

  HealthData({
    required this.steps,
    required this.sleepHours,
    required this.heartRate,
  });

  Map<String, dynamic> toJson() {
    return {
      "steps": steps,
      "sleep_hours": sleepHours,
      "heart_rate": heartRate,
    };
  }
}