import 'package:flutter/material.dart';
import 'elyra_plan.dart';
import 'elyra_tokens.dart';

ThemeData buildElyraTheme(ElyraPlan plan) {
  final colorScheme = ColorScheme.fromSeed(
    seedColor: plan.accent,
    brightness: Brightness.light,
    primary: plan.accent,
    onPrimary: plan.onAccent,
    secondary: ElyraColors.dark,
    onSecondary: Colors.white,
    surface: ElyraColors.surface,
    onSurface: ElyraColors.textPrimary,
    error: ElyraColors.danger,
  );

  return ThemeData(
    useMaterial3: true,
    fontFamily: ElyraFonts.body,
    colorScheme: colorScheme,
    scaffoldBackgroundColor: ElyraColors.bg,
    splashFactory: InkSparkle.splashFactory,
    dividerTheme: const DividerThemeData(
      color: ElyraColors.borderSoft,
      thickness: 1,
      space: 1,
    ),
    switchTheme: SwitchThemeData(
      thumbColor: const WidgetStatePropertyAll(Colors.white),
      trackColor: WidgetStateProperty.resolveWith(
        (states) => states.contains(WidgetState.selected)
            ? ElyraColors.teal
            : const Color(0xFFDCDCE2),
      ),
      trackOutlineColor: const WidgetStatePropertyAll(Colors.transparent),
    ),
    cardTheme: CardThemeData(
      color: ElyraColors.surface,
      elevation: 0,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(ElyraRadii.lg),
        side: const BorderSide(color: ElyraColors.border),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: ElyraColors.surfaceMuted,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      hintStyle: ElyraText.body(color: ElyraColors.textMuted, size: 13.5),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(ElyraRadii.md),
        borderSide: const BorderSide(color: ElyraColors.border),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(ElyraRadii.md),
        borderSide: const BorderSide(color: ElyraColors.border),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(ElyraRadii.md),
        borderSide: BorderSide(color: plan.accent, width: 1.6),
      ),
    ),
    snackBarTheme: SnackBarThemeData(
      backgroundColor: ElyraColors.dark,
      contentTextStyle: ElyraText.body(
        color: Colors.white,
        weight: FontWeight.w600,
      ),
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(ElyraRadii.md),
      ),
    ),
  );
}
