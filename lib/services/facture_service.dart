import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:tmsflow_web/models/facture.dart';
import 'auth_service.dart';

class FactureService {
  static const String baseUrl = 'http://localhost:8000';

  // GET /factures
  static Future<List<Facture>> getAllFactures() async {
    final token = AuthService.getToken();
    final response = await http.get(
      Uri.parse('$baseUrl/factures'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
    );

    if (response.statusCode == 200) {
      final List<dynamic> body = jsonDecode(response.body);
      return body.map((json) => Facture.fromJson(json)).toList();
    } else {
      throw Exception('Échec du chargement des factures');
    }
  }

  // POST /factures
  static Future<bool> createFacture(Facture facture) async {
    final token = AuthService.getToken();
    final response = await http.post(
      Uri.parse('$baseUrl/factures'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
      body: jsonEncode(facture.toJson()),
    );

    return response.statusCode == 201;
  }

  // PUT /factures/{id}
  static Future<bool> updateFacture(Facture facture) async {
    if (facture.id == null) return false;

    final token = AuthService.getToken();
    final response = await http.put(
      Uri.parse('$baseUrl/factures/${facture.id}'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
      body: jsonEncode(facture.toJson()),
    );

    return response.statusCode == 200;
  }

  // DELETE /factures/{id}
  static Future<bool> deleteFacture(int id) async {
    final token = AuthService.getToken();
    final response = await http.delete(
      Uri.parse('$baseUrl/factures/$id'),
      headers: {
        'Authorization': 'Bearer $token',
      },
    );

    return response.statusCode == 200;
  }
}
