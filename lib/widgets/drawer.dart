import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/authentication.dart';
import '../screens/new_product_register.dart';
import '../screens/product_valorations_register.dart';
import '../screens/scanner_screen.dart';

class MyDrawer extends StatelessWidget {
  const MyDrawer({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: <Widget>[
          const UserAccountsDrawerHeader(
            accountName: Text('accountName'),
            accountEmail: Text('accountEmail'),
          ),
          ListTile(
            leading: const Icon(Icons.qr_code_scanner),
            title: const Text('Scanner'),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, ScannerScreen.routeName);
            },
          ),
          ListTile(
            leading: const Icon(Icons.app_registration),
            title: const Text('Producto encontrado'),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, ProductFound.routeName);
            },
          ),
          ListTile(
            leading: const Icon(Icons.app_registration),
            title: const Text('Registrar nuevo producto'),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, ProductRegistration.routeName);
            },
          ),
          ListTile(
            leading: const Icon(Icons.logout),
            title: const Text('Logout'),
            onTap: () {
              Navigator.pop(context);
              Provider.of<Authentication>(context, listen: false).logout();
            },
          ),
        ],
      ),
    );
  }
}
