import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;

import '../../../models/profile_model.dart';

class ProfileRepository {
  final storage = const FlutterSecureStorage();

  Future<ProfileModel> fetchProfile() async {
    final userId = await storage.read(key: 'user_id');
    final token = await storage.read(key: 'accessToken');

    final response = await http.get(
      Uri.parse("https://api.viknbooks.com/api/v10/users/user-view/$userId/"),
      headers: {
        "Authorization": "Bearer $token",
        "Content-Type": "application/json",
      },
    );

    if (kDebugMode) {
      print("prof res: ${response.body}");
    }

    if (response.statusCode == 200 &&
        response.headers['content-type']!.contains('application/json')) {
      final decoded = jsonDecode(response.body);
      return ProfileModel.fromJson(decoded);
    } else {
      throw Exception("Invalid response");
    }
  }
}
