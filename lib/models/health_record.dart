class HealthRecord {

  final int steps;
  final double sleep;
  final int heartRate;
  final double fatigue;
  final DateTime timestamp;

  HealthRecord({
    required this.steps,
    required this.sleep,
    required this.heartRate,
    required this.fatigue,
    required this.timestamp,
  });

}