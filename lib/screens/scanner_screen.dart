import 'package:flutter/material.dart';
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
      body: Center(
        child: ElevatedButton(
          onPressed: () => {
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (context) => QRViewExample(),
              ),
            )
          },
          child: Text('Escanear'), // agrandar boton
        ),
      ),
    );
  }
}
