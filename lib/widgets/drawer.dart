import 'package:flutter/material.dart';
import 'package:product_scan/screens/main_screen.dart';
import 'package:product_scan/screens/new_product_register.dart';
import 'package:product_scan/screens/product_photos_screen.dart';
import 'package:product_scan/screens/product_register.dart';
import 'package:product_scan/screens/scanner_screen.dart';

class MyDrawer extends StatelessWidget {
  const MyDrawer({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: <Widget>[
          UserAccountsDrawerHeader(
            accountName: Text('accountName'),
            accountEmail: Text('accountEmail'),
          ),
          ListTile(
            leading: Icon(Icons.qr_code_scanner),
            title: Text('Scanner'),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, ScannerScreen.routeName);
            },
          ),
          ListTile(
            leading: Icon(Icons.beach_access_rounded),
            title: Text('Pantalla principal'),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, MainScreen.routeName);
            },
          ),
          ListTile(
            leading: Icon(Icons.app_registration),
            title: Text('Producto encontrado'),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, ProductRegister.routeName);
            },
          ),
          ListTile(
            leading: Icon(Icons.app_registration),
            title: Text('Registrar nuevo producto'),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, ProductRegistration.routeName);
            },
          ),
          ListTile(
            leading: Icon(Icons.app_registration),
            title: Text('Registrar LEAN'),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, ProductPhotosScreenPage.routeName);
            },
          ),
        ],
      ),
    );
  }
}
