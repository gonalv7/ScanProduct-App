import 'dart:async';
import 'dart:convert';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:product_scan/common/http_exception.dart';
import 'package:product_scan/utils/constants.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Authentication with ChangeNotifier {
  String? _token;
  DateTime? _expiryDate;
  Timer? _authTimer;
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;

  bool get isAuthenticated {
    return token != null;
  }

  String? get token {
    if (_expiryDate != null &&
        _expiryDate!.isAfter(DateTime.now()) &&
        _token != null) {
      return _token;
    }
    return null;
  }

  Future<void> authenticate(String email, String password) async {
    try {
      final prefs = await SharedPreferences.getInstance();

      UserCredential userCredential =
          await _firebaseAuth.signInWithEmailAndPassword(
        email: email,
        password: password,
      ); // ver que respuestas puede traer

      final firebaseToken = await userCredential.user?.getIdToken();
      final uid = userCredential.user?.uid;
      _expiryDate = DateTime.now().add(Duration(seconds: 86400));

      _autoLogout();
      notifyListeners();

      final _url = Uri.parse('$apiUrl/users/$uid');
      final _headers = <String, String>{
        'Content-Type': 'application/json; charset=UTF-8',
        'Authorization': 'Bearer $firebaseToken'
      };

      final response = await http
          .get(
            _url,
            headers: _headers,
          )
          .timeout(
            Duration(seconds: 10),
            onTimeout: () => throw TimeoutException(
              'Ocurrió un error de comunicación con el servidor. Intente de nuevo más tarde',
            ),
          );

      if (response.statusCode == 201) {
        final responseData = json.decode(response.body);

        if (responseData['error'] != null) {
          throw HttpException(responseData['error']);
        }

        _token = responseData['token'];
        final userData = json.encode({
          'token': _token,
          'expiryDate': _expiryDate?.toIso8601String(),
          'uid': uid
        });

        prefs.setString('userData', userData);
      } else {
        throw Exception('Error de login');
      }
    } catch (error) {
      throw error;
    }
  }

  Future<bool> tryAutoLogin() async {
    final prefs = await SharedPreferences.getInstance();

    if (!prefs.containsKey('userData')) {
      return false;
    }

    final extractedUserData =
        json.decode(prefs.getString('userData')!) as Map<String, Object>;
    final expiryDate =
        DateTime.parse(extractedUserData['expiryDate'] as String);

    if (expiryDate.isBefore(DateTime.now())) {
      return false;
    }

    _token = extractedUserData['token'] as String;
    _expiryDate = expiryDate;

    notifyListeners();
    _autoLogout();

    return true;
  }

  Future<void> logout() async {
    _token = null;
    _expiryDate = null;

    if (_authTimer != null) {
      _authTimer!.cancel();
      _authTimer = null;
    }

    await _firebaseAuth.signOut();

    notifyListeners();
    print('isAuthenticated after notify: ${this.isAuthenticated}');

    final prefs = await SharedPreferences.getInstance();
    prefs.remove('userData');
    // prefs.remove('expiryDate');
    // prefs.remove('firebaseToken');
  }

  void _autoLogout() async {
    if (_authTimer != null) {
      _authTimer!.cancel();
    }

    print({'_expiryDate': _expiryDate});

    final timeToExpiry = _expiryDate!.difference(DateTime.now()).inSeconds;
    _authTimer = Timer(Duration(seconds: timeToExpiry), logout);
  }
}
