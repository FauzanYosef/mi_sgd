import 'package:flutter/material.dart';

class AppColors {
  static const Color primary = Color(0xFF1976D2); // Biru login
  static const Color google = Color(0xFFDB4437);  // Merah Google
  static const Color background = Color(0xFFF5F5F5);
  static const Color textDark = Color(0xFF212121);
  static const Color textLight = Colors.grey;
}

final ThemeData appTheme = ThemeData(
  primaryColor: AppColors.primary,
  scaffoldBackgroundColor: Colors.white,
  fontFamily: 'Poppins',
  textTheme: const TextTheme(
    bodyMedium: TextStyle(fontSize: 16, color: AppColors.textDark),
    titleLarge: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: AppColors.textDark),
  ),
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      padding: const EdgeInsets.symmetric(vertical: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
    ),
  ),
);
