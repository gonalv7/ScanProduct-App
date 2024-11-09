import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'package:tuple/tuple.dart';

import '../utils/constants.dart';
import '../app_environment.dart';
import '../models/business.dart';

class BusinessRegisterService {
  String apiUrl = AppEnvironment.getApiURL();
  String businessRegisterUrl = '/establishments';

  Future<int> registerBusiness(String businessName) async {
    final prefs = await SharedPreferences.getInstance();
    final userData = jsonDecode(
      prefs.getString('userData')!,
    ) as Map<String, dynamic>;

    final http.Response response = await http.post(
      Uri.parse('$apiUrl$businessRegisterUrl'),
      headers: <String, String>{
        'Content-Type': 'application/json; charset=UTF-8',
        'Authorization': 'Bearer ${userData["token"]}',
        'uid': '${userData["uid"]}',
      },
      body: jsonEncode(<String, dynamic>{
        'name': businessName,
      }),
    );

    final responseStatusCode = response.statusCode;

    if (responseStatusCode == 201) {
      final establishmentJson = jsonDecode(response.body)['establishment'];
      final establishmentData = Business.fromJson(establishmentJson);
      final id = establishmentData.id;
      prefs.setString(establishmentId, '$id');
    }

    return responseStatusCode;
  }
}
