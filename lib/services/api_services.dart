import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import '../models/health_data.dart';

class ApiService {

  // Backend URL
  // If using Android emulator use 10.0.2.2
  // If using Chrome/Web use localhost
  static const String baseUrl = kIsWeb
      ? "http://localhost:8000"
      : "http://10.0.2.2:8000";

  static Future<double> predictFatigue(HealthData data) async {

    try {

      final response = await http.post(
        Uri.parse("$baseUrl/predict-fatigue"),
        headers: {
          "Content-Type": "application/json",
        },
        body: jsonEncode(data.toJson()),
      );

      print("STATUS CODE: ${response.statusCode}");
      print("RESPONSE BODY: ${response.body}");
      print("RESPONSE: ${response.body}");

      if (response.statusCode == 200) {

        final json = jsonDecode(response.body);

        return (json["fatigue_score"] as num).toDouble();

      } else {

        throw Exception("Backend error: ${response.statusCode}");

      }

    } catch (e) {

      print("API ERROR: $e");

      return 0;

    }

  }

}