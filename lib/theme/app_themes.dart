import 'package:flutter/material.dart';

class AppThemes {
  static final darkTheme = ThemeData(
    scaffoldBackgroundColor: Colors.black,
    primaryColor: Colors.white,
    brightness: Brightness.dark,
  );

  static final lightTheme = ThemeData(
    scaffoldBackgroundColor: Colors.white,
    primaryColor: Colors.black,
    brightness: Brightness.light,
  );

  static final neonTheme = ThemeData(
    scaffoldBackgroundColor: Colors.black,
    primaryColor: Colors.blueAccent,
    brightness: Brightness.dark,
  );
}
