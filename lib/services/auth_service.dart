import 'dart:convert';
import 'dart:html' as html; // ← pour Flutter Web uniquement
import 'package:http/http.dart' as http;

class AuthService {
  static const String baseUrl = 'http://localhost:8000';

  static Future<bool> login(String login, String motDePasse) async {
    final url = Uri.parse('$baseUrl/login');

    final response = await http.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'login': login,
        'mot_de_passe': motDePasse,
      }),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      html.window.localStorage['token'] = data['token'];
      html.window.localStorage['role'] = data['utilisateur']['role'];
      html.window.localStorage['login'] = data['utilisateur']['login'];

      return true;
    } else {
      return false;
    }
  }

  static void logout() {
    html.window.localStorage.remove('token');
    html.window.localStorage.remove('role');
    html.window.localStorage.remove('login');
  }

  static String? getToken() {
    return html.window.localStorage['token'];
  }

  static String? getRole() {
    return html.window.localStorage['role'];
  }

  static bool isAuthenticated() {
    return html.window.localStorage.containsKey('token');
  }
}
