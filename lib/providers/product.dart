import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import 'package:product_scan/utils/constants.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Product with ChangeNotifier {
  int? id;
  String? name;
  String? main_photo;
  String? second_photo;
  String? third_photo;
  String? barcode;

  Product({
    this.id,
    this.name,
    this.main_photo,
    this.second_photo,
    this.third_photo,
    this.barcode,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    Product product = Product(
      barcode: json['barcode'],
      id: int.tryParse(json['id']),
      main_photo: json['main_photo'],
      name: json['name'],
      second_photo: json['second_photo'],
      third_photo: json['third_photo'],
    );

    return product;
  }

  Future<Product?> getProductByBarcode(String? barcode) async {
    Product? product;

    try {
      final uri = Uri.parse('$apiUrl/products/$barcode');
      print('uri $uri');

      final prefs = await SharedPreferences.getInstance();
      final userData =
          jsonDecode(prefs.getString('userData')!) as Map<String, dynamic>;
      final token = userData['token'] as String;
      final userId = userData['UserId'] as String;

      final _headers = <String, String>{
        'Content-Type': 'application/json; charset=UTF-8',
        'Authorization': 'Bearer $token',
        'UserId': userId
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

      if (response.statusCode == 200) {
        final responseBody = jsonDecode(response.body);
        product = Product.fromJson(responseBody);
      }

      return product;
    } catch (e) {
      print('hubo error $e');
      throw e;
    }
  }
}
