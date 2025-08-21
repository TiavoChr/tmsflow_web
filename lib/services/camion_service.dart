import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:tmsflow_web/models/camion.dart';
import 'auth_service.dart';

class CamionService {
  static const String baseUrl = 'http://localhost:8000';

  // GET /camions
  static Future<List<Camion>> getAllCamions() async {
    final token = AuthService.getToken();
    final response = await http.get(
      Uri.parse('$baseUrl/camions'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
    );

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data.map((json) => Camion.fromJson(json)).toList();
    } else {
      throw Exception('Erreur lors du chargement des camions');
    }
  }

  // POST /camions
  static Future<bool> createCamion(Camion camion) async {
    final token = AuthService.getToken();
    final response = await http.post(
      Uri.parse('$baseUrl/camions'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
      body: jsonEncode(camion.toJson()),
    );

    return response.statusCode == 201;
  }

  // PUT /camions/{id}
  static Future<bool> updateCamion(Camion camion) async {
    if (camion.id == null) return false;

    final token = AuthService.getToken();
    final response = await http.put(
      Uri.parse('$baseUrl/camions/${camion.id}'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
      body: jsonEncode(camion.toJson()),
    );

    return response.statusCode == 200;
  }

  // DELETE /camions/{id}
  static Future<bool> deleteCamion(int id) async {
    final token = AuthService.getToken();
    final response = await http.delete(
      Uri.parse('$baseUrl/camions/$id'),
      headers: {
        'Authorization': 'Bearer $token',
      },
    );

    return response.statusCode == 200;
  }
}
