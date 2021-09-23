import 'package:flutter/cupertino.dart';
import 'package:product_scan/screens/business_register.dart';
import 'package:product_scan/screens/qr_example.dart';

Map<String, WidgetBuilder> getApplicationRoutes() {
  return <String, WidgetBuilder>{
    // 'login': (BuildContext context) => LoginPage(),
    'businessRegisterPage': (BuildContext context) => BusinessRegisterPage(),
    'scannerPage': (BuildContext context) => QRViewExample()
  };
}