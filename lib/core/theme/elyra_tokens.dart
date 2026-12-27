import 'package:flutter/material.dart';

abstract final class ElyraColors {
  // Exact FigCraft surface tokens
  static const Color bg = Color(0xFFF9F9F9);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceMuted = Color(0xFFF5F5F7);
  static const Color inputBg = Color(0xFFF5F5F7);
  static const Color border = Color(0xFFE8E8EC);
  static const Color borderSoft = Color(0xFFEAEAEA);

  // Dark surfaces (exact from Login 7 & Home 257)
  static const Color dark = Color(0xFF202124);
  static const Color darkDeep = Color(0xFF1B1C1F);
  static const Color darkTile = Color(0xFF2A2C30);
  static const Color darkElevated = Color(0xFF2D2F34);
  static const Color darkBorder = Color(0xFF3F424A);

  // Text hierarchy (exact from FigCraft)
  static const Color textPrimary = Color(0xFF111111);
  static const Color textDarkSoft = Color(0xFF1A1A1A);
  static const Color textLabel = Color(0xFF333333);
  static const Color textSecondary = Color(0xFF555555);
  static const Color textBodyMuted = Color(0xFF595959);
  static const Color textMuted = Color(0xFF6E6E6E);
  static const Color textDim = Color(0xFF9CA3AF);

  // Brand & plan accents
  static const Color amber = Color(0xFFFDB026);
  static const Color amberLight = Color(0xFFFDE08B);
  static const Color amberSoft = Color(0xFFFFF4DC);
  static const Color amberTint = Color(0xFFFFF9EB);
  static const Color amberText = Color(0xFFB45309);
  static const Color amberDeep = Color(0xFF8C5200);

  static const Color plum = Color(0xFF7E4560);
  static const Color plumDark = Color(0xFF5C2446);
  static const Color plumSoft = Color(0xFFF5EDF1);
  static const Color plumOnDark = Color(0xFFE6BACD);

  static const Color teal = Color(0xFF1AB5A8);
  static const Color tealSoft = Color(0xFFE7F8F6);
  static const Color tealText = Color(0xFF0F766E);

  static const Color danger = Color(0xFFD93B3B);
  static const Color dangerSoft = Color(0xFFFEE2E2);
  static const Color success = Color(0xFF0F766E);
  static const Color successSoft = Color(0xFFE7F8F6);
}

abstract final class ElyraShadows {
  /// Exact soft card shadow (`dropShadow(0, 4, 14, #000 @ 0.063)`).
  static const List<BoxShadow> card = [
    BoxShadow(
      color: Color(0x10000000),
      offset: Offset(0, 4),
      blurRadius: 14,
    ),
  ];

  /// Quick Action pill / elevated card (`dropShadow(0, 4, 14, #000 @ 0.071)`).
  static const List<BoxShadow> pill = [
    BoxShadow(
      color: Color(0x12000000),
      offset: Offset(0, 4),
      blurRadius: 14,
    ),
  ];

  /// Dark hero / Sign In button (`dropShadow(0, 6, 16, #000 @ 0.12)`).
  static const List<BoxShadow> hero = [
    BoxShadow(
      color: Color(0x1E000000),
      offset: Offset(0, 6),
      blurRadius: 16,
    ),
  ];

  /// White sheet rising over dark hero (`dropShadow(0, -6, 24, #000 @ 0.125)`).
  static const List<BoxShadow> sheetTop = [
    BoxShadow(
      color: Color(0x20000000),
      offset: Offset(0, -6),
      blurRadius: 24,
    ),
  ];

  /// Bottom Navigation Bar (`dropShadow(0, -4, 16, #000 @ 0.071)`).
  static const List<BoxShadow> bottomNav = [
    BoxShadow(
      color: Color(0x12000000),
      offset: Offset(0, -4),
      blurRadius: 16,
    ),
  ];

  static List<BoxShadow> tintedGlow(Color color, {double alpha = 0.28}) => [
        BoxShadow(
          color: color.withValues(alpha: alpha),
          offset: const Offset(0, 6),
          blurRadius: 16,
        ),
      ];
}

abstract final class ElyraRadii {
  static const double sm = 10;
  static const double md = 16;
  static const double lg = 20;
  static const double xl = 24;
  static const double sheet = 30;
  static const double pill = 999;
}

abstract final class ElyraFonts {
  static const String brand = 'Academico';
  static const String body = 'AnthropicSansDisplay';
}

abstract final class ElyraText {
  /// Only used for the serif `E` monogram & plan serif headlines (`Upgrade Plan`).
  static TextStyle brand({
    double size = 24,
    FontWeight weight = FontWeight.w700,
    Color color = ElyraColors.textPrimary,
    double? height,
  }) =>
      TextStyle(
        fontFamily: ElyraFonts.brand,
        fontSize: size,
        fontWeight: weight,
        color: color,
        height: height,
      );

  static TextStyle h1({
    Color color = ElyraColors.textPrimary,
    double size = 28,
    double? height = 1.18,
    double letterSpacing = -0.3,
  }) =>
      TextStyle(
        fontFamily: ElyraFonts.body,
        fontSize: size,
        fontWeight: FontWeight.w800,
        letterSpacing: letterSpacing,
        color: color,
        height: height,
      );

  static TextStyle h2({
    Color color = ElyraColors.textPrimary,
    double size = 20,
    double? height = 1.22,
  }) =>
      TextStyle(
        fontFamily: ElyraFonts.body,
        fontSize: size,
        fontWeight: FontWeight.w800,
        letterSpacing: -0.25,
        color: color,
        height: height,
      );

  static TextStyle h3({
    Color color = ElyraColors.textPrimary,
    double size = 15,
    FontWeight weight = FontWeight.w700,
  }) =>
      TextStyle(
        fontFamily: ElyraFonts.body,
        fontSize: size,
        fontWeight: weight,
        color: color,
        height: 1.28,
      );

  static TextStyle body({
    Color color = ElyraColors.textPrimary,
    double size = 13.5,
    FontWeight weight = FontWeight.w400,
    double? height = 1.32,
  }) =>
      TextStyle(
        fontFamily: ElyraFonts.body,
        fontSize: size,
        fontWeight: weight,
        color: color,
        height: height,
      );

  static TextStyle label({
    Color color = ElyraColors.textMuted,
    double size = 11,
    FontWeight weight = FontWeight.w700,
    double letterSpacing = 0.5,
  }) =>
      TextStyle(
        fontFamily: ElyraFonts.body,
        fontSize: size,
        fontWeight: weight,
        letterSpacing: letterSpacing,
        color: color,
      );
}
