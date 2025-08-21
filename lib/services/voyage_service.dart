import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:tmsflow_web/models/voyage.dart';
import 'auth_service.dart';

class VoyageService {
  static const String baseUrl = 'http://localhost:8000';

  // GET /voyages
  static Future<List<Voyage>> getAllVoyages() async {
    final token = AuthService.getToken();
    final response = await http.get(
      Uri.parse('$baseUrl/voyages'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
    );

    if (response.statusCode == 200) {
      final List<dynamic> body = jsonDecode(response.body);
      return body.map((json) => Voyage.fromJson(json)).toList();
    } else {
      throw Exception('Échec du chargement des tournées');
    }
  }

  // POST /voyages
  static Future<bool> createVoyage(Voyage voyage) async {
    final token = AuthService.getToken();
    final response = await http.post(
      Uri.parse('$baseUrl/voyages'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
      body: jsonEncode(voyage.toJson()),
    );

    return response.statusCode == 201;
  }

  // PUT /voyages/{id}
  static Future<bool> updateVoyage(Voyage voyage) async {
    if (voyage.id == null) return false;

    final token = AuthService.getToken();
    final response = await http.put(
      Uri.parse('$baseUrl/voyages/${voyage.id}'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
      body: jsonEncode(voyage.toJson()),
    );

    return response.statusCode == 200;
  }

  // DELETE /voyages/{id}
  static Future<bool> deleteVoyage(int id) async {
    final token = AuthService.getToken();
    final response = await http.delete(
      Uri.parse('$baseUrl/voyages/$id'),
      headers: {
        'Authorization': 'Bearer $token',
      },
    );

    return response.statusCode == 200;
  }
}
