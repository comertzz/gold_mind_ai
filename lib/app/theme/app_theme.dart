import 'package:flutter/material.dart';

class AppTheme {
  static ThemeData dark() {
    const background = Color(0xFF131313);
    const surface = Color(0xFF1C1B1B);
    const surfaceHigh = Color(0xFF2A2A2A);
    const primaryGold = Color(0xFFFFD700);
    const textMain = Color(0xFFE5E2E1);
    const textMuted = Color(0xFFD0C6AB);

    final scheme = const ColorScheme.dark().copyWith(
      primary: primaryGold,
      secondary: const Color(0xFFC9BFFF),
      surface: surface,
      onSurface: textMain,
      onPrimary: const Color(0xFF3A3000),
      error: const Color(0xFFFFB4AB),
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: scheme,
      scaffoldBackgroundColor: background,
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
      ),
      textTheme: const TextTheme(
        titleLarge: TextStyle(fontWeight: FontWeight.w800, letterSpacing: -0.3),
        titleMedium: TextStyle(fontWeight: FontWeight.w700),
        bodyMedium: TextStyle(color: textMain),
        bodySmall: TextStyle(color: textMuted),
      ),
      cardTheme: CardThemeData(
        color: surfaceHigh,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
    );
  }
}

