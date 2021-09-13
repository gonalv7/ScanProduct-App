import 'package:flutter/material.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({Key? key}) : super(key: key);

  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final deviceSize = MediaQuery.of(context).size;
    final loginCardWidth = deviceSize.width - 30;
    final loginCardHeight = deviceSize.height - 390;

    return Container(
      color: Colors.deepPurple.shade200,
      child: Center(
        child: Container(
          width: loginCardWidth,
          height: loginCardHeight,
          color: Colors.white,
          padding: EdgeInsets.all(40),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              TextField(
                decoration: InputDecoration(
                  labelText: 'Email',
                  hintText: 'Ingrese su email',
                  filled: true,
                ),
                textInputAction: TextInputAction.next,
              ),
              TextField(
                controller: _passwordController,
                decoration: InputDecoration(
                  labelText: 'Contraseña',
                  hintText: 'Ingrese su contraseña',
                  filled: true,
                ),
              ),
              SizedBox(height: 10),
              Container(
                child: SizedBox(
                  width: loginCardWidth,
                  height: 48,
                  child: ElevatedButton(
                    onPressed: () => {print('HOLA $loginCardHeight')},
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
    );
  }
}
