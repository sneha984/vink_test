import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;

import '../../../models/sales_model.dart';

class SalesRepository {
  final FlutterSecureStorage storage = const FlutterSecureStorage();

  Future<List<SaleModel>> fetchSales(int userId, int page) async {
    final token = await storage.read(key: 'accessToken');

    final response = await http.post(
      Uri.parse("https://www.api.viknbooks.com/api/v10/sales/sale-list-page/"),
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $token",
      },
      body: jsonEncode({
        "BranchID": 1,
        "CompanyID": "1901b825-fe6f-418d-b5f0-7223d0040d08",
        "CreatedUserID": userId,
        "PriceRounding": 2,
        "page_no": page,
        "items_per_page": 10,
        "type": "Sales",
        "WarehouseID": 1,
      }),
    );

    final decoded = jsonDecode(response.body);

    if (kDebugMode) {
      print("response: $decoded");
    }

    if (response.statusCode == 200) {
      final List data = decoded['data'] ?? [];
      return data.map((e) => SaleModel.fromJson(e)).toList();
    } else {
      throw Exception(decoded['message'] ?? "Failed to load sales");
    }
  }
}
