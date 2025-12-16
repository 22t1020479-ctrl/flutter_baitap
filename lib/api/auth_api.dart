import 'dart:convert';
import 'package:http/http.dart' as http;

class AuthAPI {
  String? accessToken;

  Future<String?> login(String username, String password) async {
    final url = Uri.parse('https://example.com/login');

    final res = await http.post(
      url,
      body: {
        'username': username,
        'password': password,
      },
    );

    if (res.statusCode == 200) {
      final data = jsonDecode(res.body);
      accessToken = data['access_token'];
      return accessToken;
    }
    return null;
  }
}

final authAPI = AuthAPI();
