
import 'package:flutter/material.dart';

class AppTheme {
  static const Color primaryGreen = Color(0xFF218838);
  static const Color darkGreen = Color(0xFF14532D);
  static const Color lightGreen = Color(0xFFEAF5EC);
  static const Color background = Color(0xFFF8FAF8);

  static ThemeData get theme {
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: background,
      colorScheme: ColorScheme.fromSeed(
        seedColor: primaryGreen,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: background,
        foregroundColor: darkGreen,
        elevation: 0,
        centerTitle: false,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(
            color: Color(0xFFDCE8DE),
          ),
        ),
      ),
    );
  }
}
