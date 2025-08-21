import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:tmsflow_web/models/log.dart';
import 'auth_service.dart';

class LogService {
  static const String baseUrl = 'http://localhost:8000';

  // GET /logs
  static Future<List<Log>> getAllLogs() async {
    final token = AuthService.getToken();
    final response = await http.get(
      Uri.parse('$baseUrl/logs'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
    );

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data.map((json) => Log.fromJson(json)).toList();
    } else if (response.statusCode == 403) {
      throw Exception("Accès refusé : vous n'êtes pas superadmin.");
    } else {
      throw Exception("Erreur lors du chargement des logs.");
    }
  }
}
