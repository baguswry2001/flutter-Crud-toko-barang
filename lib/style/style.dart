import 'package:flutter/material.dart';

class AppTheme {
  // Font family global
  static const String _fontFamily = 'Poppins';

  // Warna dasar
  static const Color primaryColor = Color(0xFF2196F3); // biru
  static const Color secondaryColor = Color(0xFF757575); // abu-abu
  static const Color backgroundColor = Colors.white;
  static const Color textColor = Colors.black87;
  static const Color buttonTextColor = Colors.white;

  // Light theme
  static ThemeData get lightTheme {
    return ThemeData(
      fontFamily: _fontFamily, // set font untuk semua teks
      primaryColor: primaryColor,
      scaffoldBackgroundColor: backgroundColor,
      brightness: Brightness.light,

      // Text Theme (atur semua style teks)
      textTheme: const TextTheme(
        headlineLarge: TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.bold,
          color: textColor,
        ),
        headlineMedium: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: textColor,
        ),
        bodyLarge: TextStyle(fontSize: 16, color: textColor),
        bodyMedium: TextStyle(fontSize: 14, color: textColor),
        labelLarge: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color: buttonTextColor,
        ),
      ),

      // Elevated Button Theme
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryColor,
          foregroundColor: buttonTextColor,
          minimumSize: const Size.fromHeight(50),
          padding: const EdgeInsets.symmetric(vertical: 15),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
      ),

      // Input Field Theme
      inputDecorationTheme: InputDecorationTheme(
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
        contentPadding: const EdgeInsets.symmetric(
          vertical: 12,
          horizontal: 16,
        ),
        labelStyle: const TextStyle(color: secondaryColor),
      ),
    );
  }
}
