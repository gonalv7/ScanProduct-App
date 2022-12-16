import 'dart:convert';

import 'package:product_scan/utils/constants.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../app_environment.dart';
import '../models/business.dart';

class BusinessRegisterService {
  String _apiUrl = AppEnvironment.getApiURL();
  String _businessRegisterUrl = '/establishments';

  Future<String?> registerBusiness(String businessName) async {
    final prefs = await SharedPreferences.getInstance();
    final userData = jsonDecode(
      prefs.getString('userData')!,
    ) as Map<String, dynamic>;

    final http.Response response = await http.post(
      Uri.parse('$_apiUrl$_businessRegisterUrl'),
      headers: <String, String>{
        'Content-Type': 'application/json; charset=UTF-8',
        'Authorization': 'Bearer ${userData["token"]}',
        'uid': '${userData["uid"]}',
      },
      body: jsonEncode(<String, dynamic>{
        'name': businessName,
      }),
    );

    if (response.statusCode == 201) {
      // If the server did return a 201 CREATED response,
      // then parse the JSON.
      final establishmentJson = jsonDecode(response.body)['establishment'];
      final establishmentData = Business.fromJson(establishmentJson);
      final id = establishmentData.id;
      final name = establishmentData.name;
      final prefs = await SharedPreferences.getInstance();
      prefs.setString(establishmentId, '$id');
      return name;
    } else {
      return null;
    }
  }
}
