import 'dart:async';
import 'dart:convert';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:product_scan/common/constants.dart';
import 'package:product_scan/common/http_exception.dart';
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

  Future<void> dummyAuthentication(String email, String password) async {
    _token = '123';
    _expiryDate = DateTime.now().add(Duration(seconds: 86400));

    try {
      final prefs = await SharedPreferences.getInstance();

      _autoLogout();
      notifyListeners();

      final userData = json.encode({
        'token': _token,
        'expiryDate': _expiryDate?.toIso8601String(),
      });

      prefs.setString('userData', userData);
    } catch (error) {
      print(error);
      throw (error);
    }
  }

  Future<void> authenticate(
      String email, String password, String urlSegment) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      // final firebaseToken = prefs.getString('firebaseToken');

      UserCredential userCredential =
          await _firebaseAuth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      _token = await userCredential.user?.getIdToken();

      final uid = userCredential.user?.uid;
      // 86400 seconds = 1 hour
      _expiryDate = DateTime.now().add(Duration(seconds: 86400));

      _autoLogout();
      notifyListeners();

      final userData = json.encode({
        'token': _token,
        'expiryDate': _expiryDate?.toIso8601String(),
      });

      prefs.setString('userData', userData);
      // final _url = '${Constants.apiUrl}/users/$uid';

      // final response = await http
      //     .post(
      //       _url,
      //       headers: _headers,
      //       body: json.encode({
      //         'email': email,
      //         'password': password,
      //         'firebaseToken': firebaseToken
      //       }),
      //     )
      //     .timeout(
      //       Duration(seconds: 5),
      //       onTimeout: () => throw TimeoutException(
      //         'Ocurrió un error de comunicación con el servidor. Intente de nuevo más tarde',
      //       ),
      //     );

      // final responseData = json.decode(response.body);
      // print(responseData);

      // if (responseData['error'] != null) {
      //   throw HttpException(responseData['error']);
      // }

      // _token = responseData['token'];
      // print(_token);
      // final payload = Jwt.parseJwt(_token);
      // _userId = payload['userId'].toString();
      // _userEmail = payload['email'];
      // _expiryDate = DateTime.now().add(
      //   Duration(
      //     seconds: int.parse(
      //       payload['exp'].toString(),
      //     ),
      //   ),
      // );
      // _autoLogout();
      // notifyListeners();

      // final userData = json.encode({
      //   'token': _token,
      //   'expiryDate': _expiryDate?.toIso8601String(),
      // });

      // prefs.setString('userData', userData);
    } catch (error) {
      print(error);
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
    prefs.remove('expiryDate');
    prefs.remove('firebaseToken');
  }

  void _autoLogout() {
    if (_authTimer != null) {
      _authTimer!.cancel();
    }

    final timeToExpiry = _expiryDate!.difference(DateTime.now()).inSeconds;
    _authTimer = Timer(Duration(seconds: timeToExpiry), logout);
  }
}
