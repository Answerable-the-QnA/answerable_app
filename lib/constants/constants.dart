import 'package:flutter/material.dart';

String uri = 'http://<ip-address>/api/v1';

class GlobalVariables {
  // COLORS
  static const appBarGradient = LinearGradient(
    colors: [
      Colors.blueAccent,
      Colors.lightBlueAccent,
    ],
    stops: [0.5, 1.0],
  );

  static const secondaryColor = Colors.blueAccent;
  static const backgroundColor = Colors.white;
  static const Color greyBackgroundColor = Color(0xfff5f5f5);

}