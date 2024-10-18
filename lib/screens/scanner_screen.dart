import 'package:flutter/material.dart';

import '../screens/qr_scanner.dart';
import '../utils/constants.dart';
import '../utils/size_config.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ScannerScreen extends StatefulWidget {
  static const routeName = '/scanner';

  const ScannerScreen({super.key});

  @override
  _ScannerStateScreen createState() => _ScannerStateScreen();
}

class _ScannerStateScreen extends State<ScannerScreen> {
  late SharedPreferences _prefs;

  @override
  void initState() {
    super.initState();
    _initPrefs();
  }

  _initPrefs() async {
    _prefs = await SharedPreferences.getInstance();
  }

  @override
  Widget build(BuildContext context) {
    final _appBar = AppBar(
      title: const Text('Escanear producto'),
      automaticallyImplyLeading: false,
    );
    final _buttonWidth = SizeConfig.screenWidth / 1.5;
    final _buttonHeight = SizeConfig.screenHeight * 0.07;

    return WillPopScope(
        onWillPop: () async => false,
        child: Scaffold(
          appBar: _appBar,
          body: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  child: SizedBox(
                    width: _buttonWidth,
                    height: _buttonHeight,
                    child: ElevatedButton.icon(
                      icon: const Icon(Icons.qr_code_scanner),
                      onPressed: () {
                        // Navigator.of(context).pushNamed(QRScanner.routeName);
                      },
                      label: const Text(
                        'Escanear',
                        style: TextStyle(fontSize: 20),
                      ),
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(8),
                  child: SizedBox(
                    width: _buttonWidth,
                    height: _buttonHeight,
                    child: ElevatedButton.icon(
                      icon: const Icon(Icons.done_outline_rounded),
                      onPressed: () {
                        Navigator.pop(context);
                        _prefs.remove(establishmentId);
                      },
                      label: const Text(
                        'Finalizar registro',
                        style: TextStyle(fontSize: 20),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ));
  }
}
