import 'package:flutter/material.dart';
import '../providers/product_provider.dart';
import '../screens/business_register_screen.dart';
import '../utils/constants.dart';
import 'package:provider/provider.dart';
import 'package:flutter/services.dart';

import '../screens/loading_screen.dart';
import '../providers/authentication.dart';
import '../screens/login_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../routes.dart';
import 'bar_code_scanner.dart';
// import 'new_qr_scanner.dart';
// import 'qr_scanner.dart';

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  late SharedPreferences _prefs;
  String? businessId;

  @override
  void initState() {
    super.initState();
    _initPrefs();
    // initializeFlutterFire();
  }

  _initPrefs() async {
    _prefs = await SharedPreferences.getInstance();
    businessId = _prefs.getString(establishmentId);
  }

  @override
  Widget build(BuildContext context) {
    SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (context) => Authentication(),
        ),
        ChangeNotifierProvider<ProductProvider>(
          create: (context) => ProductProvider(),
        )
      ],
      child: Consumer<Authentication>(
        builder: (ctx, auth, _) => MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: ThemeData(primarySwatch: Colors.purple),
          home: auth.isAuthenticated
              ? const BusinessRegisterPage()
              : FutureBuilder(
                  future: auth.tryAutoLogin(),
                  builder: (ctx, authResultSnapshot) =>
                      authResultSnapshot.connectionState ==
                              ConnectionState.waiting
                          ? const LoadingScreen()
                          : const LoginScreen(),
                ),
          routes: getApplicationRoutes(),
        ),
      ),
    );
  }
}
