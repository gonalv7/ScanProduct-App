import 'dart:convert';
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:scan_product_app/app_environment.dart';
import 'package:scan_product_app/models/product.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tuple/tuple.dart';

class ProductProvider with ChangeNotifier {
  Future<Tuple2<Product?, int>> getProductByBarcode(String? barcode) async {
    Product? product;
    final String apiUrl = AppEnvironment.getApiURL();

    try {
      final uri = Uri.parse('$apiUrl/products/$barcode');
      print('uri $uri');
      print('code $barcode');

      final prefs = await SharedPreferences.getInstance();
      final userData =
          jsonDecode(prefs.getString('userData')!) as Map<String, dynamic>;

      final token = userData['token'] as String;
      final userId = userData['uid'] as String;

      final headers = <String, String>{
        'Content-Type': 'application/json; charset=UTF-8',
        'Authorization': 'Bearer $token',
        'uid': userId
      };

      final response = await http
          .get(
            uri,
            headers: headers,
          )
          .timeout(
            const Duration(seconds: 10),
            onTimeout: () => throw TimeoutException(
              'Ocurrió un error de comunicación con el servidor. Intente de nuevo más tarde',
            ),
          );

      if (response.statusCode == 200) {
        final responseBody = jsonDecode(response.body);
        product = Product.fromJson(responseBody);
        return Tuple2(product,
            response.statusCode); // Return product with status code 200
      }

      return Tuple2(
          null, response.statusCode); // Return null if status code is not 200
    } catch (e) {
      print('hubo error $e');
      return const Tuple2(
          null, 500); // Return null with status code 500 on error
    }
  }
}
