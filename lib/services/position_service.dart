import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:tmsflow_web/models/position.dart';
import 'auth_service.dart';

class PositionService {
  static const String baseUrl = 'http://localhost:8000';

  // GET /positions
  static Future<List<Position>> getAllPositions() async {
    final token = AuthService.getToken();
    final response = await http.get(
      Uri.parse('$baseUrl/positions'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
    );

    if (response.statusCode == 200) {
      final List<dynamic> body = jsonDecode(response.body);
      return body.map((json) => Position.fromJson(json)).toList();
    } else {
      throw Exception('Échec du chargement des positions');
    }
  }

  // POST /positions
  static Future<bool> createPosition(Position position) async {
    final token = AuthService.getToken();
    final response = await http.post(
      Uri.parse('$baseUrl/positions'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
      body: jsonEncode(position.toJson()),
    );

    return response.statusCode == 201;
  }

  // PUT /positions/{id}
  static Future<bool> updatePosition(Position position) async {
    if (position.id == null) return false;

    final token = AuthService.getToken();
    final response = await http.put(
      Uri.parse('$baseUrl/positions/${position.id}'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
      body: jsonEncode(position.toJson()),
    );

    return response.statusCode == 200;
  }

  // DELETE /positions/{id}
  static Future<bool> deletePosition(int id) async {
    final token = AuthService.getToken();
    final response = await http.delete(
      Uri.parse('$baseUrl/positions/$id'),
      headers: {
        'Authorization': 'Bearer $token',
      },
    );

    return response.statusCode == 200;
  }
}
