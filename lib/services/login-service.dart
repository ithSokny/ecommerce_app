import 'dart:convert';
import 'package:ecommerce_app/configs/app-config.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class LoginService {
  Future<String?> loginService(String username, String password) async {
    final url = Uri.parse("${AppConfig().baseUrl}${AppConfig().login}");

    var response = await http.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'username': username,
        'password': password
      }),
    );
    print("repone:${response.statusCode}");

    if (response.statusCode == 200 || response.statusCode == 201) {
      final data = jsonDecode(response.body);
      final token = data['accessToken'];

      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('accessToken', token);

      return token;
    } else {
      print("Login failed: ${response.statusCode}");
      print("Body: ${response.body}");
      return null;
    }
  }
}
