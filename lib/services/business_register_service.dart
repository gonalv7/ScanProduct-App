import 'dart:convert';

import 'package:product_scan/utils/constants.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../models/business.dart';

class BusinessRegisterService {
  String _businessRegisterUrl = '/establishments';

  Future<String?> registerBusiness(String businessName) async {
    print(businessName);
    final prefs = await SharedPreferences.getInstance();
    final userData =
        json.decode(prefs.getString('userData')!) as Map<String, dynamic>;

    print('$apiUrl$_businessRegisterUrl');

    final http.Response response = await http.post(
      Uri.parse('$apiUrl$_businessRegisterUrl'),
      headers: <String, String>{
        'Content-Type': 'application/json; charset=UTF-8',
        'Authorization': '${userData["token"]}',
        'userid': '${userData["uid"]}',
      },
      body: jsonEncode(<String, dynamic>{
        'name': businessName,
      }),
    );

    print(json.decode(response.body));

    print(response.statusCode);
    if (response.statusCode == 201) {
      // If the server did return a 201 CREATED response,
      // then parse the JSON.
      final establishmentJson = json.decode(response.body)['establishment'];
      final establishmentData = Business.fromJson(establishmentJson);
      final id = establishmentData.id;
      final name = establishmentData.name;

      print({'establishmentData': establishmentData});
      final prefs = await SharedPreferences.getInstance();
      prefs.setString('establishmentId', '$id');
      return name;
    } else {
      return null;
    }
  }
}
