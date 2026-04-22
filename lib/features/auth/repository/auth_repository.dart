import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

class AuthRepository {
  Future<Map<String, dynamic>> login(String username, String password) async {
    final response = await http.post(
      Uri.parse("https://api.accounts.vikncodes.com/api/v1/users/login"),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        "username": username,
        "password": password,
        "is_mobile": true,
      }),
    );

    final decoded = jsonDecode(response.body);

    if (kDebugMode) {
      print("res: $decoded");
    }

    if (response.statusCode == 200) {
      if (decoded['data'] == null) {
        throw Exception(decoded['error'] ?? "Login failed");
      }

      final data = decoded['data'];

      final token = data['access'];
      final userId = data['user_id'];

      return {"token": token, "user_id": userId};
    } else {
      throw Exception(decoded['error'] ?? "Login failed");
    }
  }
}
