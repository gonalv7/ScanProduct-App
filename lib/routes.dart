import 'package:flutter/material.dart';

import 'package:product_scan/screens/new_product_register.dart';
import 'package:product_scan/screens/product_valorations_register.dart';
import 'package:product_scan/screens/qr_scanner.dart';
import 'package:product_scan/screens/scanner_screen.dart';
import 'package:product_scan/screens/business_register_screen.dart';
import 'screens/login_screen.dart';

Map<String, WidgetBuilder> getApplicationRoutes() {
  return <String, WidgetBuilder>{
    '/login': (BuildContext context) => LoginScreen(),
    '/businessRegisterPage': (BuildContext context) => BusinessRegisterPage(),
    '/scannerPage': (BuildContext context) => QRScanner(),
    '/scanner': (BuildContext context) => ScannerScreen(),
    '/productFound': (BuildContext context) => ProductFound(),
    '/newProductRegistration': (BuildContext context) => ProductRegistration(),
  };
}
