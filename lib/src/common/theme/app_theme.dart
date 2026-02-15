import 'package:flutter/material.dart';

class AppTheme {

  ThemeData get lightTheme {
    return ThemeData(
      brightness: Brightness.light,
    );
  }

  ThemeData get darkTheme {
    return ThemeData(
      brightness: Brightness.dark,
    );
  }
  
}