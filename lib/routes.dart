import 'package:product_scan/screens/business_register_screen.dart';
import 'package:product_scan/screens/main_screen.dart';
import 'package:product_scan/screens/product_photos_screen.dart';
import 'package:flutter/material.dart';

import 'package:product_scan/screens/new_product_register.dart';
import 'package:product_scan/screens/product_register.dart';
import 'package:product_scan/screens/qr_example.dart';
import 'package:product_scan/screens/scanner_screen.dart';

Map<String, WidgetBuilder> getApplicationRoutes() {
  return <String, WidgetBuilder>{
    // 'login': (BuildContext context) => LoginPage(),
    '/businessRegisterPage': (BuildContext context) => BusinessRegisterPage(),
    '/scannerPage': (BuildContext context) => QRViewExample(),
    '/scanner': (BuildContext context) => ScannerScreen(),
    '/product_photos': (BuildContext context) => ProductPhotosScreenPage(),
    '/mainScreen': (BuildContext context) => MainScreen(),
    '/productRegister': (BuildContext context) => ProductRegister(),
    '/newProductRegistration': (BuildContext context) => ProductRegistration(),
  };
}
