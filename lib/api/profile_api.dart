import 'dart:convert';
import 'package:http/http.dart' as http;
import 'auth_api.dart';
import '../models/profile.dart';

class ProfileAPI {
  Future<Profile> getProfile() async {
    final url = Uri.parse('https://dummyjson.com/auth/me');

    final res = await http.get(
      url,
      headers: {
        'Authorization': 'Bearer ${authAPI.accessToken}',
      },
    );

    final data = jsonDecode(res.body);
    return Profile.fromJson(data);
  }
}

final profileAPI = ProfileAPI();
