import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:tmsflow_web/models/chauffeur.dart';
import 'auth_service.dart';

class ChauffeurService {
  static const String baseUrl = 'http://localhost:8000';

  // GET /chauffeurs
  static Future<List<Chauffeur>> getAllChauffeurs() async {
    final token = AuthService.getToken();
    final response = await http.get(
      Uri.parse('$baseUrl/chauffeurs'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
    );

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data.map((json) => Chauffeur.fromJson(json)).toList();
    } else {
      throw Exception('Erreur lors du chargement des chauffeurs');
    }
  }

  // POST /chauffeurs
  static Future<bool> createChauffeur(Chauffeur chauffeur) async {
    final token = AuthService.getToken();
    final response = await http.post(
      Uri.parse('$baseUrl/chauffeurs'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
      body: jsonEncode(chauffeur.toJson()),
    );

    return response.statusCode == 201;
  }

  // PUT /chauffeurs/{id}
  static Future<bool> updateChauffeur(Chauffeur chauffeur) async {
    if (chauffeur.id == null) return false;

    final token = AuthService.getToken();
    final response = await http.put(
      Uri.parse('$baseUrl/chauffeurs/${chauffeur.id}'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
      body: jsonEncode(chauffeur.toJson()),
    );

    return response.statusCode == 200;
  }

  // DELETE /chauffeurs/{id}
  static Future<bool> deleteChauffeur(int id) async {
    final token = AuthService.getToken();
    final response = await http.delete(
      Uri.parse('$baseUrl/chauffeurs/$id'),
      headers: {
        'Authorization': 'Bearer $token',
      },
    );

    return response.statusCode == 200;
  }
}
