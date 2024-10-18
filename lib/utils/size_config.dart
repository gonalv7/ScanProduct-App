import 'package:flutter/material.dart';

class SizeConfig {
  static MediaQueryData mediaQueryData = new MediaQueryData();
  static double screenWidth = 411.4;
  static double screenHeight = 683.4;
  static double appBarHeight = 0;
  static double statusBarHeight = 0;

  static double blockSizeHorizontal = 6.8;
  static double blockSizeVertical = 4.1;

  void init(BuildContext context) {
    mediaQueryData = MediaQuery.of(context);
    screenWidth = mediaQueryData.size.width;
    screenHeight = mediaQueryData.size.height;
    appBarHeight = AppBar().preferredSize.height;
    statusBarHeight = mediaQueryData.padding.top;
    blockSizeHorizontal = screenWidth / 100;
    blockSizeVertical = screenHeight / 100;
  }
}
// SizeConfig.blockSizeVertical * 0.02