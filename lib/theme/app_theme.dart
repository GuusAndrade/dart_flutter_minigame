import 'package:flutter/material.dart';

/// Paleta e tema centralizados — visual “arcade / RPG leve” para web.
abstract final class AppTheme {
  static const Color bgDeep = Color(0xFF0B1020);
  static const Color bgCard = Color(0xFF141B2F);
  static const Color accentCyan = Color(0xFF3EE2FF);
  static const Color accentGold = Color(0xFFFFD36A);
  static const Color accentMagenta = Color(0xFFE056FD);
  static const Color success = Color(0xFF4ADE80);
  static const Color textMuted = Color(0xFF94A3B8);

  static ThemeData dark() {
    final base = ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      fontFamily: 'Segoe UI',
    );
    return base.copyWith(
      scaffoldBackgroundColor: bgDeep,
      colorScheme: ColorScheme.fromSeed(
        seedColor: accentCyan,
        brightness: Brightness.dark,
        primary: accentCyan,
        secondary: accentGold,
        surface: bgCard,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
      ),
      cardTheme: CardThemeData(
        color: bgCard,
        elevation: 8,
        shadowColor: Colors.black.withValues(alpha: 0.45),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
      dividerTheme: DividerThemeData(
        color: Colors.white.withValues(alpha: 0.08),
      ),
      textTheme: base.textTheme.apply(
        bodyColor: Colors.white,
        displayColor: Colors.white,
      ),
    );
  }

  static BoxDecoration heroGradient() {
    return const BoxDecoration(
      gradient: LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          Color(0xFF0F172A),
          Color(0xFF1E1B4B),
          Color(0xFF0B1020),
        ],
        stops: [0.0, 0.45, 1.0],
      ),
    );
  }
}
