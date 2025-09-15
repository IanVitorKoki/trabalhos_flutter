import 'package:flutter/material.dart';

class AppTheme {
  // Paleta principal (altere aqui para mudar todo o app)
  static final Color primary = Color(0xFFEF5350); // vermelho vibrante
  static final Color accent = Color(0xFFFFC107); // amarelo de destaque

  static final ThemeData lightTheme = ThemeData(
    primaryColor: primary,
    colorScheme: ColorScheme.fromSwatch(primarySwatch: Colors.red).copyWith(secondary: accent),
    scaffoldBackgroundColor: Colors.white,
    appBarTheme: AppBarTheme(
      backgroundColor: primary,
      foregroundColor: Colors.white,
    ),
    inputDecorationTheme: InputDecorationTheme(
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
    ),
  );

  static final ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    primaryColor: primary,
    colorScheme: ColorScheme.fromSwatch(brightness: Brightness.dark, primarySwatch: Colors.red).copyWith(secondary: accent),
  );
}
