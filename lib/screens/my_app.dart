import 'package:flutter/material.dart';
import 'package:product_scan/providers/product_provider.dart';
import 'package:product_scan/screens/business_register_screen.dart';
import 'package:provider/provider.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/services.dart';

import 'package:product_scan/screens/loading_screen.dart';
import 'package:product_scan/providers/authentication.dart';
import 'package:product_scan/screens/login_screen.dart';
import '../routes.dart';

class MyApp extends StatefulWidget {
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool _initialized = false;
  bool _error = false;

  // Define an async function to initialize FlutterFire
  void initializeFlutterFire() async {
    try {
      // Wait for Firebase to initialize and set `_initialized` state to true
      await Firebase.initializeApp();
      setState(() {
        _initialized = true;
      });
    } catch (e) {
      // Set `_error` state to true if Firebase initialization fails
      setState(() {
        _error = true;
      });
    }
  }

  @override
  void initState() {
    super.initState();
    initializeFlutterFire();
  }

  @override
  Widget build(BuildContext context) {
    SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

    if (_error) {
      return MaterialApp(
        home: Scaffold(
          body: Center(
            child: Text('There was an error setting up firebase'),
          ),
        ),
      );
    }

    if (!_initialized) {
      return MaterialApp(
        home: LoadingScreen(),
      );
    }

    return MultiProvider(
      providers: [
        ChangeNotifierProvider<Authentication>.value(
          value: Authentication(),
        ),
        // ChangeNotifierProvider(create: (context) => Authentication()),
        ChangeNotifierProvider<ProductProvider>.value(
          value: ProductProvider(),
        )
      ],
      child: Consumer<Authentication>(
        builder: (ctx, auth, _) => MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: ThemeData(primarySwatch: Colors.purple),
          // home: LoginScreen(),
          home: auth.isAuthenticated
              ? BusinessRegisterPage()
              : FutureBuilder(
                  future: auth.tryAutoLogin(),
                  builder: (ctx, authResultSnapshot) =>
                      authResultSnapshot.connectionState ==
                              ConnectionState.waiting
                          ? LoadingScreen()
                          : LoginScreen(),
                ),
          routes: getApplicationRoutes(),
        ),
      ),
    );
  }
}
