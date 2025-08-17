import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'tokens.dart';

ThemeData buildAppTheme(Brightness brightness) {
  final scheme = ColorScheme.fromSeed(
    seedColor: AppTokens.primary,
    brightness: brightness,
    primary: AppTokens.primary,
    surface: AppTokens.surface,
    error: AppTokens.error,
  );

  final base = ThemeData(
    useMaterial3: true,
    colorScheme: scheme,
    scaffoldBackgroundColor: scheme.surface,
  );

  final textTheme = GoogleFonts.interTextTheme(base.textTheme).copyWith(
    headlineSmall: GoogleFonts.inter(
      fontSize: AppTokens.fs2Xl,
      fontWeight: FontWeight.w700,
      color: AppTokens.onSurface,
    ),
    titleLarge: GoogleFonts.inter(
      fontSize: AppTokens.fsXl,
      fontWeight: FontWeight.w800,
      color: AppTokens.onSurface,
    ),
    titleMedium: GoogleFonts.inter(
      fontSize: AppTokens.fsLg,
      fontWeight: FontWeight.w600,
      color: AppTokens.onSurface,
    ),
    bodyMedium: GoogleFonts.inter(
      fontSize: AppTokens.fsMd,
      fontWeight: FontWeight.w400,
      color: AppTokens.ink900.withOpacity(0.9),
    ),
    bodySmall: GoogleFonts.inter(
      fontSize: AppTokens.fsSm,
      fontWeight: FontWeight.w400,
      color: AppTokens.ink500,
    ),
  );

  return base.copyWith(textTheme: textTheme);
}
