import 'package:flutter/foundation.dart';

class AppEnvironment {
  static const String _prodApiUrl = "https://scan-product-prod.fly.dev/api";
  static const String _devApiUrl =
      "https://6def-179-24-192-175.ngrok-free.app/api";

  //https://scan-product-dev.fly.dev/api

  static String getApiURL() {
    if (kReleaseMode) {
      return _prodApiUrl;
    } else {
      return _devApiUrl;
    }
  }
}
