import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:product_scan/models/product.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../app_environment.dart';

class ProductProvider with ChangeNotifier {
  Future<Product?> getProductByBarcode(String? barcode) async {
    Product? product;
    final String _apiUrl = AppEnvironment.getApiURL();

    try {
      final uri = Uri.parse('$_apiUrl/products/$barcode');
      print('uri $uri');
      print('code $barcode');

      final prefs = await SharedPreferences.getInstance();
      final userData =
          jsonDecode(prefs.getString('userData')!) as Map<String, dynamic>;

      final token = userData['token'] as String;
      final userId = userData['uid'] as String;

      final _headers = <String, String>{
        'Content-Type': 'application/json; charset=UTF-8',
        'Authorization': 'Bearer $token',
        'uid': '$userId'
      };

      final response = await http
          .get(
            uri,
            headers: _headers,
          )
          .timeout(
            Duration(seconds: 10),
            onTimeout: () => throw TimeoutException(
              'Ocurrió un error de comunicación con el servidor. Intente de nuevo más tarde',
            ),
          );

      print(response.statusCode);

      if (response.statusCode == 200) {
        final responseBody = jsonDecode(response.body);
        product = Product.fromJson(responseBody);
        return product;
      }

      return null;
    } catch (e) {
      print('hubo error $e');
      throw e;
    }
  }
}
