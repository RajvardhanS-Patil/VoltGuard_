import 'package:flutter/material.dart';

import 'color_tokens.dart';
import 'radii.dart';
import 'theme_extensions.dart';
import 'typography.dart';

export 'theme_extensions.dart';

// ─────────────────────────────────────────────────────────────────────────────
// VoltGuard Design System — Master Theme Assembly
//
// This file is the ONLY import a feature screen needs:
//   `import 'package:voltguard/core/theme/app_theme.dart';`
//
// Everything else (colors, typography, extensions) is composed here into
// Material ThemeData objects. The dark theme is the PRIMARY target.
// ─────────────────────────────────────────────────────────────────────────────

class AppTheme {
  AppTheme._();

  // ═════════════════════════════════════════════════════════════════════════
  // DARK THEME (primary)
  // ═════════════════════════════════════════════════════════════════════════

  static ThemeData get dark {
    final scheme = ColorScheme(
      brightness: Brightness.dark,

      // Primary
      primary:          VGColors.primary,
      onPrimary:        VGColors.textInverse,
      primaryContainer: VGColors.primaryMuted,
      onPrimaryContainer: VGColors.primary,

      // Secondary — maps to accent/energy cyan
      secondary:          VGColors.accent,
      onSecondary:        VGColors.textInverse,
      secondaryContainer: VGColors.accentMuted,
      onSecondaryContainer: VGColors.accent,

      // Tertiary — maps to success
      tertiary:          VGColors.success,
      onTertiary:        VGColors.textInverse,
      tertiaryContainer: VGColors.successMuted,
      onTertiaryContainer: VGColors.success,

      // Error
      error:          VGColors.danger,
      onError:        VGColors.textPrimary,
      errorContainer: VGColors.dangerMuted,
      onErrorContainer: VGColors.danger,

      // Surfaces
      surface:          VGColors.surface0,
      onSurface:        VGColors.textPrimary,
      onSurfaceVariant: VGColors.textSecondary,

      // Outlines
      outline:        VGColors.borderDefault,
      outlineVariant: VGColors.borderSubtle,

      // Inverse
      inverseSurface:   VGColors.textPrimary,
      onInverseSurface: VGColors.canvas,
      inversePrimary:   VGColors.primaryHover,

      // Scrim / shadow
      scrim:  const Color(0x80000000),
      shadow: const Color(0x40000000),

      surfaceTint: VGColors.primary,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: scheme,
      scaffoldBackgroundColor: VGColors.surface0,
      canvasColor: VGColors.canvas,
      textTheme: VGTypography.textTheme(scheme),

      // ── App Bar ─────────────────────────────────────────────────────────
      appBarTheme: AppBarTheme(
        backgroundColor: VGColors.surface0,
        foregroundColor: VGColors.textPrimary,
        elevation: 0,
        scrolledUnderElevation: 0,
        surfaceTintColor: Colors.transparent,
        centerTitle: false,
        titleTextStyle: VGTypography.titleMd.copyWith(
          color: VGColors.textPrimary,
        ),
      ),

      // ── Cards ───────────────────────────────────────────────────────────
      cardTheme: CardThemeData(
        color: VGColors.surface1,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: VGRadii.card,
          side: const BorderSide(color: VGColors.borderSubtle, width: 1),
        ),
        margin: EdgeInsets.zero,
      ),

      // ── Dialogs / Sheets ────────────────────────────────────────────────
      dialogTheme: DialogThemeData(
        backgroundColor: VGColors.surface2,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(borderRadius: VGRadii.lgRadius),
      ),

      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: VGColors.surface2,
        surfaceTintColor: Colors.transparent,
        shape: const RoundedRectangleBorder(borderRadius: VGRadii.sheet),
      ),

      // ── Buttons ─────────────────────────────────────────────────────────
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: VGColors.primary,
          foregroundColor: VGColors.textInverse,
          disabledBackgroundColor: VGColors.surface2,
          disabledForegroundColor: VGColors.textDisabled,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          shape: RoundedRectangleBorder(borderRadius: VGRadii.button),
          textStyle: VGTypography.bodyLg.copyWith(fontWeight: FontWeight.w600),
        ),
      ),

      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: VGColors.textPrimary,
          disabledForegroundColor: VGColors.textDisabled,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          shape: RoundedRectangleBorder(borderRadius: VGRadii.button),
          side: const BorderSide(color: VGColors.borderDefault),
          textStyle: VGTypography.bodyLg.copyWith(fontWeight: FontWeight.w600),
        ),
      ),

      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: VGColors.primary,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          shape: RoundedRectangleBorder(borderRadius: VGRadii.button),
          textStyle: VGTypography.bodyLg.copyWith(fontWeight: FontWeight.w600),
        ),
      ),

      // ── Inputs ──────────────────────────────────────────────────────────
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: VGColors.surface1,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: VGRadii.input,
          borderSide: const BorderSide(color: VGColors.borderDefault),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: VGRadii.input,
          borderSide: const BorderSide(color: VGColors.borderDefault),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: VGRadii.input,
          borderSide: const BorderSide(color: VGColors.primary, width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: VGRadii.input,
          borderSide: const BorderSide(color: VGColors.danger),
        ),
        hintStyle: VGTypography.bodyLg.copyWith(color: VGColors.textTertiary),
        labelStyle: VGTypography.bodyLg.copyWith(color: VGColors.textSecondary),
      ),

      // ── Dividers ────────────────────────────────────────────────────────
      dividerTheme: const DividerThemeData(
        color: VGColors.borderSubtle,
        thickness: 1,
        space: 1,
      ),

      // ── Navigation ──────────────────────────────────────────────────────
      navigationRailTheme: NavigationRailThemeData(
        backgroundColor: VGColors.surface0,
        indicatorColor: VGColors.primaryMuted,
        selectedIconTheme: const IconThemeData(color: VGColors.primary),
        unselectedIconTheme: const IconThemeData(color: VGColors.textTertiary),
        selectedLabelTextStyle: VGTypography.caption.copyWith(
          color: VGColors.primary,
          fontWeight: FontWeight.w600,
        ),
        unselectedLabelTextStyle: VGTypography.caption.copyWith(
          color: VGColors.textTertiary,
        ),
      ),

      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: VGColors.surface0,
        indicatorColor: VGColors.primaryMuted,
        surfaceTintColor: Colors.transparent,
        labelTextStyle: WidgetStatePropertyAll(
          VGTypography.micro.copyWith(color: VGColors.textSecondary),
        ),
      ),

      // ── Chips ───────────────────────────────────────────────────────────
      chipTheme: ChipThemeData(
        backgroundColor: VGColors.surface2,
        disabledColor: VGColors.surface1,
        selectedColor: VGColors.primaryMuted,
        side: const BorderSide(color: VGColors.borderSubtle),
        shape: RoundedRectangleBorder(borderRadius: VGRadii.fullRadius),
        labelStyle: VGTypography.caption.copyWith(color: VGColors.textSecondary),
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      ),

      // ── Tooltips ────────────────────────────────────────────────────────
      tooltipTheme: TooltipThemeData(
        decoration: BoxDecoration(
          color: VGColors.surface3,
          borderRadius: VGRadii.smRadius,
          border: Border.all(color: VGColors.borderDefault),
        ),
        textStyle: VGTypography.caption.copyWith(color: VGColors.textPrimary),
      ),

      // ── Snackbar ────────────────────────────────────────────────────────
      snackBarTheme: SnackBarThemeData(
        backgroundColor: VGColors.surface3,
        contentTextStyle: VGTypography.bodyMd.copyWith(
          color: VGColors.textPrimary,
        ),
        shape: RoundedRectangleBorder(borderRadius: VGRadii.mdRadius),
        behavior: SnackBarBehavior.floating,
      ),

      // ── Scrollbar ───────────────────────────────────────────────────────
      scrollbarTheme: ScrollbarThemeData(
        thumbColor: WidgetStatePropertyAll(
          VGColors.textTertiary.withValues(alpha: 0.3),
        ),
        radius: const Radius.circular(4),
        thickness: const WidgetStatePropertyAll(4),
      ),

      // ── Theme Extensions ────────────────────────────────────────────────
      extensions: const [
        FlowStateColors.dark,
        RiskTierColors.standard,
        SurfaceColors.dark,
        BorderColors.dark,
      ],
    );
  }

  // ═════════════════════════════════════════════════════════════════════════
  // LIGHT THEME (secondary — kept for accessibility)
  // ═════════════════════════════════════════════════════════════════════════

  static ThemeData get light {
    final scheme = ColorScheme.fromSeed(
      seedColor: VGColors.primary,
      brightness: Brightness.light,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      colorScheme: scheme,
      scaffoldBackgroundColor: const Color(0xFFF8F9FB),
      textTheme: VGTypography.textTheme(scheme),
      extensions: const [
        FlowStateColors.light,
        RiskTierColors.standard,
        SurfaceColors.light,
        BorderColors.light,
      ],
    );
  }
}

// ── Re-export convenience accessors ──────────────────────────────────────────
// So feature files only need `import '.../app_theme.dart'` for everything.
