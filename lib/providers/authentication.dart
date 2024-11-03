import 'dart:async';
import 'dart:convert';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../common/http_exception.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../app_environment.dart';

class Authentication with ChangeNotifier {
  String? _token;
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;

  final String _apiUrl = AppEnvironment.getApiURL();

  bool get isAuthenticated {
    return _token != null;
  }

  String? get token {
    if (_token != null) {
      return _token;
    }

    return null;
  }

  Future<void> authenticate(String email, String password) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      print(email);
      print(password);
      UserCredential userCredential = await _firebaseAuth
          .signInWithEmailAndPassword(
            email: email,
            password: password,
          )
          .timeout(
            const Duration(seconds: 10),
            onTimeout: () => throw TimeoutException(
              'Ocurrió un error de comunicación con el servidor. Intente de nuevo más tarde',
            ),
          );

      final firebaseToken = await userCredential.user?.getIdToken();
      final uid = userCredential.user?.uid;
      final url = Uri.parse('$_apiUrl/users');
      final headers = <String, String>{
        'Content-Type': 'application/json; charset=UTF-8',
        'Authorization': 'Bearer $firebaseToken',
        'uid': '$uid'
      };

      final response = await http
          .get(
            url,
            headers: headers,
          )
          .timeout(
            const Duration(seconds: 10),
            onTimeout: () => throw TimeoutException(
              'Ocurrió un error de comunicación con el servidor. Intente de nuevo más tarde',
            ),
          );

      if (response.statusCode == 201) {
        final responseData = jsonDecode(response.body);

        if (responseData['error'] != null) {
          throw HttpException(responseData['error']);
        }

        _token = responseData['token'];

        final userData = json.encode({'token': _token, 'uid': uid});
        print(userData);
        print(token);

        notifyListeners();
        prefs.setString('userData', userData);
      } else {
        print(_apiUrl);
        print(response.statusCode);
        print(response.body);
        throw Exception('Error de login');
      }
    } catch (error) {
      rethrow;
    }
  }

  Future<bool> tryAutoLogin() async {
    final prefs = await SharedPreferences.getInstance();

    if (!prefs.containsKey('userData')) {
      return false;
    }

    final extractedUserData =
        jsonDecode(prefs.getString('userData')!) as Map<String, dynamic>;

    _token = extractedUserData['token'] as String;

    notifyListeners();

    return true;
  }

  Future<void> logout() async {
    _token = null;
    await _firebaseAuth.signOut();

    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    prefs.remove('userData');
  }
}
