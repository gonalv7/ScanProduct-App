import 'package:flutter/material.dart';
import 'package:scan_product_app/screens/bar_code_scanner.dart';

import './screens/new_product_register.dart';
import './screens/product_valorations_register.dart';
import './screens/scanner_screen.dart';
import './screens/business_register_screen.dart';
import 'screens/login_screen.dart';

Map<String, WidgetBuilder> getApplicationRoutes() {
  return <String, WidgetBuilder>{
    '/login': (BuildContext context) => const LoginScreen(),
    '/businessRegisterPage': (BuildContext context) =>
        const BusinessRegisterPage(),
    '/scannerPage': (BuildContext context) => const BarcodeScannerScreen(),
    '/scanner': (BuildContext context) => const ScannerScreen(),
    '/productFound': (BuildContext context) => const ProductFound(),
    '/newProductRegistration': (BuildContext context) =>
        const ProductRegistration(),
  };
}
