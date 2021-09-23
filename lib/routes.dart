import 'package:flutter/cupertino.dart';
import 'package:product_scan/screens/business_register.dart';
import 'package:product_scan/screens/main_screen.dart';
import 'package:product_scan/screens/qr_example.dart';
import 'package:product_scan/screens/scanner_screen.dart';

Map<String, WidgetBuilder> getApplicationRoutes() {
  return <String, WidgetBuilder>{
    // 'login': (BuildContext context) => LoginPage(),
    '/businessRegisterPage': (BuildContext context) => BusinessRegisterPage(),
    '/scannerPage': (BuildContext context) => QRViewExample(),
    '/scanner': (BuildContext context) => ScannerScreen(),
    '/main_screen': (BuildContext context) => MainScreen(),
  };
}
