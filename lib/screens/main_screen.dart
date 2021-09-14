import 'package:flutter/material.dart';
import 'package:product_scan/providers/authentication.dart';
import 'package:provider/provider.dart';

class MainScreen extends StatelessWidget {
  static const routeName = '/main_screen';

  const MainScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Pantalla principal'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Text('Pantalla principal'),
            ElevatedButton(
              onPressed: () => {
                Provider.of<Authentication>(context, listen: false).logout()
              },
              child: Text('Log out'),
            )
          ],
        ),
      ),
    );
  }
}
