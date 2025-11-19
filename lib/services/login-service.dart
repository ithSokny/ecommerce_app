import 'dart:convert';
import 'package:ecommerce_app/configs/app-config.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
class LoginService {
  Future<String?> loginService(String username, String password) async {
    var url = Uri.https(AppConfig().baseUrl, AppConfig().login);
    var response = await http.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'username': username, 'password': password}),
    );

    if (response.statusCode == 201) {
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      var data = jsonDecode(response.body);
      var token = data['token'];
      await prefs.setString('token', token);
      return token;
    } else {
      return null;
    }
  }
}
