import 'package:flutter/material.dart';
import 'package:product_scan/widgets/password_field.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({Key? key}) : super(key: key);

  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  var _isLoading = false;
  final GlobalKey<FormState> _formKey = GlobalKey();
  final _passwordController = TextEditingController();
  final _passwordFocus = FocusNode();
  Map<String, String> _authenticationData = {
    'email': '',
    'password': '',
  };

  @override
  void dispose() {
    _passwordController.dispose();
    _passwordFocus.dispose();
    super.dispose();
  }

  // bool _isEmailValid(String email) {
  //   return EmailValidator.validate(email);
  // }

  Future<void> _submit() async {
    if (_formKey.currentState!.validate()) {
      return;
    }
    _formKey.currentState?.save();
    setState(() {
      _isLoading = true;
    });
    await Future.delayed(Duration(seconds: 2));
    setState(() {
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final deviceSize = MediaQuery.of(context).size;
    final loginCardWidth = deviceSize.width - 30;
    final loginCardHeight = 293.0;

    return Container(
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
                  // key: _formKey, // se puede agregar widget Form
                  textInputAction: TextInputAction.next,
                  // onFieldSubmitted: (_) =>
                  //     FocusScope.of(context).requestFocus(_passwordFocus),
                  keyboardType: TextInputType.emailAddress,
                  validator: (value) {
                    // value = value?.trim();
                    if (value == null || value.isEmpty || value.length < 8) {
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
                    // icon: Icon(Icons.email_outlined),
                  ),
                ),
                PasswordField(
                  controller: _passwordController,
                  // focusNode: _passwordFocus,
                  labelText: 'Contraseña',
                  hintText: 'Ingrese su contraseña',
                  filled: true,
                  // icon: Icon(Icons.lock),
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
    );
  }
}
