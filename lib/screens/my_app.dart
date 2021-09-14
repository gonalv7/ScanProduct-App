import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:flutter/services.dart';
import 'package:product_scan/screens/loading_screen.dart';
import 'package:product_scan/screens/main_screen.dart';
import 'package:product_scan/providers/authentication.dart';
import 'package:product_scan/screens/login_screen.dart';
import 'package:product_scan/screens/scanner_screen.dart';
import 'package:product_scan/widgets/drawer.dart';

class MyApp extends StatefulWidget {
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

    return MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: Authentication()),
      ],
      child: Consumer<Authentication>(
        builder: (ctx, auth, _) => MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Flutter Demo',
          theme: ThemeData(primarySwatch: Colors.purple),
          home: auth.isAuthenticated
              ? ScannerScreen()
              : FutureBuilder(
                  future: auth.tryAutoLogin(),
                  builder: (ctx, authResultSnapshot) =>
                      authResultSnapshot.connectionState ==
                              ConnectionState.waiting
                          ? LoadingScreen()
                          : LoginScreen(),
                ),
          routes: {
            ScannerScreen.routeName: (context) => ScannerScreen(),
            MainScreen.routeName: (context) => MainScreen(),
          },
        ),
      ),
    );
  }
}
