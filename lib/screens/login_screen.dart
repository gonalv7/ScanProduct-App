import 'dart:async';
import 'dart:io';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:product_scan/common/http_exception.dart';
import 'package:product_scan/providers/authentication.dart';
import 'package:product_scan/utils/alert_dialog.dart';
import 'package:product_scan/widgets/password_field.dart';
import 'package:provider/provider.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({Key? key}) : super(key: key);

  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  var _isLoading = false;
  final GlobalKey<FormState> _formKey = GlobalKey();
  final _passwordFocus = FocusNode();
  Map<String, String> _authenticationData = {
    'email': '',
    'password': '',
  };

  @override
  void dispose() {
    _passwordFocus.dispose();
    super.dispose();
  }

  // bool _isEmailValid(String email) {
  //   return EmailValidator.validate(email);
  // }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }
    _formKey.currentState?.save();
    setState(() => _isLoading = true);

    try {
      final _email = _authenticationData['email'] as String;
      final _password = _authenticationData['password'] as String;

      await Provider.of<Authentication>(
        context,
        listen: false,
      ).authenticate(_email, _password);
    } on HttpException catch (error) {
      print(error.message);
    } on SocketException catch (error) {
      print(error);

      const errorMessage =
          'No se pudo establecer la comunicación con el servidor. '
          'Asegúrate de tener conexión a internet';

      showAlertDialog(
        context,
        'No se pudo establecer la comunicación con el servidor',
        'Asegúrate de tener conexión a internet',
      );
      print(errorMessage);
    } on TimeoutException catch (error) {
      print(error);

      showAlertDialog(
        context,
        'Error al iniciar sesión',
        'Por favor, intente nuevamente',
      );
    } on FirebaseAuthException catch (error) {
      print(error);

      showAlertDialog(
        context,
        'Error al iniciar sesión',
        'Por favor, verifique sus credenciales',
      );
    } catch (error) {
      print(error);

      showAlertDialog(
        context,
        'Error al iniciar sesión',
        'Por favor, intente nuevamente',
      );

      const errorMessage =
          'Ha ocurrido un error. Por favor intente de nuevo más tarde';
      print(errorMessage);
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final deviceSize = MediaQuery.of(context).size;
    final loginCardWidth = deviceSize.width - 30;
    final loginCardHeight = 305.0;

    return Scaffold(
      body: Container(
        color: Colors.deepPurple.shade200,
        child: Center(
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(6),
              color: Colors.white,
            ),
            width: loginCardWidth,
            height: loginCardHeight,
            padding: EdgeInsets.all(40),
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  TextFormField(
                    initialValue: 'test2@test.com',
                    textInputAction: TextInputAction.next,
                    onFieldSubmitted: (_) =>
                        FocusScope.of(context).requestFocus(_passwordFocus),
                    keyboardType: TextInputType.emailAddress,
                    validator: (value) {
                      if (value == null ||
                          value.isEmpty ||
                          !value.contains('@')) {
                        //|| value.length < 8) {
                        return 'El email ingresado no es válido';
                      }
                      return null;
                    },
                    onSaved: (value) {
                      _authenticationData['email'] =
                          value != null ? value.trim() : '';
                    },
                    decoration: InputDecoration(
                      labelText: 'Email',
                      hintText: 'Ingrese su email',
                      filled: true,
                    ),
                  ),
                  SizedBox(height: 5),
                  PasswordField(
                    focusNode: _passwordFocus,
                    labelText: 'Contraseña',
                    hintText: 'Ingrese su contraseña',
                    filled: true,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'La contraseña ingresada no es válida';
                      }
                      return null;
                    },
                    onSaved: (value) {
                      _authenticationData['password'] =
                          value != null ? value.trim() : '';
                    },
                  ),
                  SizedBox(height: 10),
                  if (_isLoading)
                    CircularProgressIndicator()
                  else
                    Container(
                      child: SizedBox(
                        width: loginCardWidth,
                        height: 48,
                        child: ElevatedButton(
                          onPressed: () => _submit(),
                          child: Text('Ingresar'),
                          style: ElevatedButton.styleFrom(
                            textStyle: TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
