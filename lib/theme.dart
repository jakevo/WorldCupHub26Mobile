import 'package:flutter/material.dart';

/// Colors and text styles mirror the Ember web app so the mobile port
/// feels consistent.  See app/styles/app.css :root on the web repo.
class WcColors {
  static const ink = Color(0xFF0A1128);
  static const ink2 = Color(0xFF1B2242);
  static const muted = Color(0xFF8892B8);
  static const accent = Color(0xFFE5174A);
  static const accent2 = Color(0xFFFF4D6D);
  static const surface = Color(0xFFFFFFFF);
  static const surface2 = Color(0xFFF5F7FF);
  static const border = Color(0xFFE6E9F4);
  static const gold = Color(0xFFFFB627);
}

ThemeData buildLightTheme() {
  final scheme = ColorScheme.fromSeed(
    seedColor: WcColors.accent,
    brightness: Brightness.light,
  ).copyWith(
    primary: WcColors.accent,
    secondary: WcColors.accent2,
    surface: WcColors.surface,
    onSurface: WcColors.ink,
  );

  return ThemeData(
    useMaterial3: true,
    colorScheme: scheme,
    scaffoldBackgroundColor: WcColors.surface2,
    fontFamily: 'Inter',
    appBarTheme: const AppBarTheme(
      backgroundColor: WcColors.ink,
      foregroundColor: Colors.white,
      elevation: 0,
    ),
    textTheme: const TextTheme(
      headlineLarge: TextStyle(
        fontSize: 28,
        fontWeight: FontWeight.w900,
        letterSpacing: -0.5,
        color: WcColors.ink,
      ),
      titleLarge: TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.w800,
        color: WcColors.ink,
      ),
      bodyMedium: TextStyle(fontSize: 14, color: WcColors.ink),
      labelSmall: TextStyle(
        fontSize: 11,
        fontWeight: FontWeight.w800,
        letterSpacing: 1.4,
        color: WcColors.muted,
      ),
    ),
  );
}
