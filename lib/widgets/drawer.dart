import 'package:flutter/material.dart';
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
        ],
      ),
    );
  }
}
