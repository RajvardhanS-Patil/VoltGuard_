import 'package:flutter/material.dart';

import 'color_tokens.dart';
import 'typography.dart';
import 'radii.dart';

/// Next-Generation VoltGuard Theme (V2)
/// Implements Tesla Energy / Palantir Foundry aesthetic with deep canvas, 
/// glassmorphism support, and high-contrast typography.
class VGThemeV2 {
  VGThemeV2._();

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: VGColors.canvas,
      primaryColor: VGColors.primary,
      colorScheme: const ColorScheme.dark(
        primary: VGColors.primary,
        secondary: VGColors.accent,
        surface: VGColors.surface0,
        surfaceContainerHighest: VGColors.surface1, // equivalent to surfaceVariant
        error: VGColors.danger,
        onPrimary: Colors.white,
        onSecondary: Colors.black,
        onSurface: VGColors.textPrimary,
        onError: Colors.white,
      ),
      textTheme: TextTheme(
        displayLarge: VGTypography.displayLg,
        displayMedium: VGTypography.displaySm.copyWith(fontSize: 48),
        displaySmall: VGTypography.displaySm,
        headlineLarge: VGTypography.headingLg,
        headlineMedium: VGTypography.headingMd,
        headlineSmall: VGTypography.headingSm,
        titleLarge: VGTypography.titleLg,
        bodyLarge: VGTypography.bodyLg,
        bodyMedium: VGTypography.bodyMd,
        bodySmall: VGTypography.caption,
        labelSmall: VGTypography.micro,
      ),
      cardTheme: CardThemeData(
        color: VGColors.surface1.withValues(alpha: 0.7), // Glassmorphic base
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: VGRadii.card,
          side: const BorderSide(color: VGColors.borderSubtle, width: 1),
        ),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
        iconTheme: IconThemeData(color: VGColors.textPrimary),
      ),
      dividerTheme: const DividerThemeData(
        color: VGColors.borderSubtle,
        thickness: 1,
        space: 1,
      ),
    );
  }

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: const Color(0xFFF8FAFC),
      primaryColor: VGColors.primary,
      colorScheme: const ColorScheme.light(
        primary: VGColors.primary,
        secondary: VGColors.accent,
        surface: Colors.white,
        surfaceContainerHighest: Color(0xFFF1F5F9), // equivalent to surfaceVariant
        error: VGColors.danger,
        onPrimary: Colors.white,
        onSecondary: Colors.black,
        onSurface: Color(0xFF0F172A),
        onError: Colors.white,
      ),
      textTheme: TextTheme(
        displayLarge: VGTypography.displayLg.copyWith(color: const Color(0xFF0F172A)),
        displayMedium: VGTypography.displaySm.copyWith(fontSize: 48, color: const Color(0xFF0F172A)),
        displaySmall: VGTypography.displaySm.copyWith(color: const Color(0xFF0F172A)),
        headlineLarge: VGTypography.headingLg.copyWith(color: const Color(0xFF0F172A)),
        headlineMedium: VGTypography.headingMd.copyWith(color: const Color(0xFF0F172A)),
        headlineSmall: VGTypography.headingSm.copyWith(color: const Color(0xFF0F172A)),
        titleLarge: VGTypography.titleLg.copyWith(color: const Color(0xFF1E293B)),
        bodyLarge: VGTypography.bodyLg.copyWith(color: const Color(0xFF334155)),
        bodyMedium: VGTypography.bodyMd.copyWith(color: const Color(0xFF334155)),
        bodySmall: VGTypography.caption.copyWith(color: const Color(0xFF475569)),
        labelSmall: VGTypography.micro.copyWith(color: const Color(0xFF64748B)),
      ),
      cardTheme: CardThemeData(
        color: Colors.white.withValues(alpha: 0.8), // Glassmorphic base
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: VGRadii.card,
          side: const BorderSide(color: Color(0xFFE2E8F0), width: 1),
        ),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
        iconTheme: IconThemeData(color: Color(0xFF0F172A)),
      ),
      dividerTheme: const DividerThemeData(
        color: Color(0xFFE2E8F0),
        thickness: 1,
        space: 1,
      ),
    );
  }
}
