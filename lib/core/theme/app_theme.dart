import 'package:flutter/material.dart';

class AppTheme {
  const AppTheme._();

  static const _seed = Color(0xFF22D3EE);

  static ThemeData light() {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(seedColor: _seed),
      scaffoldBackgroundColor: const Color(0xFFF7F9FC),
      cardTheme: const CardThemeData(margin: EdgeInsets.symmetric(vertical: 8)),
    );
  }

  static ThemeData dark() {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: ColorScheme.fromSeed(seedColor: _seed, brightness: Brightness.dark),
      scaffoldBackgroundColor: const Color(0xFF0B1120),
      cardTheme: const CardThemeData(
        color: Color(0xFF111827),
        margin: EdgeInsets.symmetric(vertical: 8),
      ),
    );
  }
}
