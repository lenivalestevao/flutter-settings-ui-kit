import 'package:flutter/material.dart';

class AppTheme {
  AppTheme._();

  /// Colors the user can pick on the Appearance screen.
  static const List<Color> accents = [
    Color(0xFF5B5BF0),
    Color(0xFF0F8B8D),
    Color(0xFFE5484D),
    Color(0xFFF08C00),
    Color(0xFF2F9E44),
  ];

  static const List<String> accentNames = [
    'Indigo', 'Teal', 'Red', 'Orange', 'Green', //
  ];

  static ThemeData build(Color seed, Brightness brightness) {
    final scheme =
        ColorScheme.fromSeed(seedColor: seed, brightness: brightness);
    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
