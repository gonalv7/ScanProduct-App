import 'package:flutter/material.dart';
import 'package:product_scan/screens/login_screen.dart';
import 'package:product_scan/screens/scanner_screen.dart';
import 'package:product_scan/widgets/drawer.dart';

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(primarySwatch: Colors.purple),
      home: Scaffold(
        appBar: AppBar(
          title: Text('Flutter Demo'),
        ),
        drawer: MyDrawer(),
        body: LoginScreen(),
      ),
      routes: {
        ScannerScreen.routeName: (context) => ScannerScreen(),
      },
    );
  }
}
