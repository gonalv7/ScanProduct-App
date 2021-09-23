import 'dart:convert';

import 'package:product_scan/utils/constants.dart';
import 'package:http/http.dart' as http;

import '../models/business.dart';

class BusinessRegisterService {
  String _businessRegisterUrl = '/establishments';

  Future<Business?> registerBusiness(String name) async {
    final http.Response response = await http.post(
      Uri.https(apiUrl, _businessRegisterUrl),
      headers: <String, String>{
        'Content-Type': 'application/json; charset=UTF-8',
      },
      body: jsonEncode(<String, dynamic> {
        'name': name,
      }),
    );

    if (response.statusCode == 200) {
      // If the server did return a 201 CREATED response,
      // then parse the JSON.
      return Business.fromJson(json.decode(response.body));
    } else {
      return null;
    }
  }
}
