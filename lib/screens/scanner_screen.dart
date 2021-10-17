import 'package:flutter/material.dart';
import 'package:product_scan/screens/business_register_screen.dart';
import 'package:product_scan/screens/qr_example.dart';
import 'package:product_scan/widgets/drawer.dart';

class ScannerScreen extends StatefulWidget {
  static const routeName = '/scanner';

  const ScannerScreen({Key? key}) : super(key: key);

  @override
  _ScannerStateScreen createState() => _ScannerStateScreen();
}

class _ScannerStateScreen extends State<ScannerScreen> {
  @override
  Widget build(BuildContext context) {
    final _appBar = AppBar(title: Text('Escanear producto'));

    return Scaffold(
      appBar: _appBar,
      drawer: MyDrawer(),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          ElevatedButton(
            onPressed: () => {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => QRViewExample(),
                ),
              )
            },
            child: Text('Escanear'), // agrandar boton
          ),
          Container(
            margin: EdgeInsets.all(8),
            child: ElevatedButton(
              child: Text('Finalizar registro'),
              onPressed: () {
                Navigator.pop(context);
                Navigator.pop(context);
                Navigator.pushNamed(context, BusinessRegisterPage.route);
              },
            ),
          ),
        ],
      ),
    );
  }
}
