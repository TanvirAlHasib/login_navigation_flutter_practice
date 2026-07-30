import 'package:flutter/material.dart';

class LightTheme {
  ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    scaffoldBackgroundColor: Colors.white,
    iconTheme: IconThemeData(
      color: Colors.black,
      opacity: 0.7
    ),
    cardColor: Colors.white,
  );
}