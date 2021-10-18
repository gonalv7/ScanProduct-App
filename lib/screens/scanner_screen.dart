import 'package:flutter/material.dart';
import 'package:product_scan/screens/business_register_screen.dart';
import 'package:product_scan/screens/qr_example.dart';
import 'package:product_scan/utils/size_config.dart';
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
    final _buttonWidth = SizeConfig.screenWidth / 1.5;
    final _buttonHeight = SizeConfig.screenHeight * 0.07;

    return Scaffold(
      appBar: _appBar,
      drawer: MyDrawer(),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: EdgeInsets.all(8),
              child: SizedBox(
                width: _buttonWidth,
                height: _buttonHeight,
                child: ElevatedButton.icon(
                  icon: Icon(Icons.qr_code_scanner),
                  onPressed: () => {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) => QRViewExample(),
                      ),
                    )
                  },
                  label: Text(
                    'Escanear',
                    style: TextStyle(fontSize: 20),
                  ),
                ),
              ),
            ),
            Container(
              padding: EdgeInsets.all(8),
              child: SizedBox(
                width: _buttonWidth,
                height: _buttonHeight,
                child: ElevatedButton.icon(
                  icon: Icon(Icons.done_outline_rounded),
                  onPressed: () {
                    Navigator.pop(context);
                    Navigator.pop(context);
                    Navigator.pushNamed(context, BusinessRegisterPage.route);
                  },
                  label: Text(
                    'Finalizar registro',
                    style: TextStyle(fontSize: 20),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
