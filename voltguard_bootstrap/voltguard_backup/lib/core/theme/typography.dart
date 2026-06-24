import 'package:flutter/material.dart';

// ─────────────────────────────────────────────────────────────────────────────
// VoltGuard Design System — Typography
//
// Font strategy:
//   • Primary: System default (Roboto / SF Pro / Segoe UI) — universally
//     excellent, zero-latency. When google_fonts is added, swap to Inter
//     by uncommenting the fontFamily overrides below.
//   • Monospace: System monospace for data readouts. Swap to JetBrains Mono
//     via google_fonts when available.
//
// Scale rationale:
//   • Dashboard UIs need MORE size steps than consumer apps because they
//     layer headings, KPI values, labels, and captions in tight vertical
//     space. The scale below provides 13 distinct sizes.
//   • Letter-spacing is tightened on large sizes (display/heading) for the
//     compact, engineered feel of Palantir / Linear.
//   • Line-heights are generous on body sizes for readability in dense
//     information panels.
// ─────────────────────────────────────────────────────────────────────────────

class VGTypography {
  VGTypography._();

  // Uncomment when google_fonts is added to pubspec.yaml:
  // static const String _fontFamily = 'Inter';
  // static const String _monoFamily = 'JetBrains Mono';

  // ── Type Scale ───────────────────────────────────────────────────────────

  static const TextStyle displayLg = TextStyle(
    fontSize: 24,
    height: 32 / 24,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.24, // -0.01em
  );

  static const TextStyle displaySm = TextStyle(
    fontSize: 20,
    height: 28 / 20,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.2, // -0.01em
  );

  static const TextStyle headingLg = TextStyle(
    fontSize: 16,
    height: 24 / 16,
    fontWeight: FontWeight.w600,
    letterSpacing: 0,
  );

  static const TextStyle headingMd = TextStyle(
    fontSize: 16,
    height: 24 / 16,
    fontWeight: FontWeight.w600,
    letterSpacing: 0,
  );

  static const TextStyle headingSm = TextStyle(
    fontSize: 14,
    height: 20 / 14,
    fontWeight: FontWeight.w600,
    letterSpacing: 0,
  );

  static const TextStyle titleLg = TextStyle(
    fontSize: 16,
    height: 24 / 16,
    fontWeight: FontWeight.w600,
    letterSpacing: 0,
  );

  static const TextStyle titleMd = TextStyle(
    fontSize: 14,
    height: 20 / 14,
    fontWeight: FontWeight.w600,
    letterSpacing: 0,
  );

  static const TextStyle bodyLg = TextStyle(
    fontSize: 16,
    height: 24 / 16,
    fontWeight: FontWeight.w400,
    letterSpacing: 0,
  );

  static const TextStyle bodyMd = TextStyle(
    fontSize: 14,
    height: 20 / 14,
    fontWeight: FontWeight.w400,
    letterSpacing: 0,
  );

  static const TextStyle caption = TextStyle(
    fontSize: 12,
    height: 18 / 12,
    fontWeight: FontWeight.w400,
    letterSpacing: 0,
  );

  static const TextStyle micro = TextStyle(
    fontSize: 11,
    height: 14 / 11,
    fontWeight: FontWeight.w500,
    letterSpacing: 0.55, // 0.05em
  );

  // ── Weight Variants ──────────────────────────────────────────────────────

  // ── Monospace Styles ─────────────────────────────────────────────────────

  static const TextStyle monoLg = TextStyle(
    fontSize: 20,
    height: 28 / 20,
    fontWeight: FontWeight.w600,
    fontFeatures: [FontFeature.tabularFigures()],
    letterSpacing: -0.2,
  );

  static const TextStyle monoMd = TextStyle(
    fontSize: 14,
    height: 20 / 14,
    fontWeight: FontWeight.w500,
    fontFeatures: [FontFeature.tabularFigures()],
    letterSpacing: 0,
  );

  static const TextStyle monoSm = TextStyle(
    fontSize: 12,
    height: 18 / 12,
    fontWeight: FontWeight.w400,
    fontFeatures: [FontFeature.tabularFigures()],
    letterSpacing: 0,
  );

  static const TextStyle monoXs = TextStyle(
    fontSize: 11,
    height: 14 / 11,
    fontWeight: FontWeight.w400,
    fontFeatures: [FontFeature.tabularFigures()],
    letterSpacing: 0,
  );

  // ── Material TextTheme Builder ───────────────────────────────────────────
  // Maps VoltGuard's custom scale onto Material's TextTheme so
  // `Theme.of(context).textTheme.*` returns the right styles with
  // scheme-derived colors applied.

  static TextTheme textTheme(ColorScheme scheme) {
    return TextTheme(
      displayLarge: displayLg.copyWith(color: scheme.onSurface),
      displayMedium: displaySm.copyWith(color: scheme.onSurface),
      displaySmall: headingLg.copyWith(color: scheme.onSurface),
      headlineLarge: headingLg.copyWith(color: scheme.onSurface),
      headlineMedium: headingMd.copyWith(color: scheme.onSurface),
      headlineSmall: headingSm.copyWith(color: scheme.onSurface),
      titleLarge: titleLg.copyWith(color: scheme.onSurface),
      titleMedium: titleMd.copyWith(color: scheme.onSurface),
      titleSmall: bodyLg.copyWith(
        fontWeight: FontWeight.w600,
        color: scheme.onSurface,
      ),
      bodyLarge: bodyLg.copyWith(color: scheme.onSurface),
      bodyMedium: bodyMd.copyWith(color: scheme.onSurface),
      bodySmall: caption.copyWith(color: scheme.onSurfaceVariant),
      labelLarge: bodyLg.copyWith(
        fontWeight: FontWeight.w600,
        letterSpacing: 0.1,
        color: scheme.onSurface,
      ),
      labelMedium: caption.copyWith(
        fontWeight: FontWeight.w500,
        color: scheme.onSurfaceVariant,
      ),
      labelSmall: micro.copyWith(color: scheme.onSurfaceVariant),
    );
  }
}

// ── TextStyle Extensions ─────────────────────────────────────────────────────
// Convenience modifiers so callers can write:
//   `VGTypography.bodyLg.medium.secondary(context)`
// instead of verbose .copyWith chains.

extension VGTextStyleWeight on TextStyle {
  TextStyle get medium   => copyWith(fontWeight: FontWeight.w500);
  TextStyle get semiBold => copyWith(fontWeight: FontWeight.w600);
  TextStyle get bold     => copyWith(fontWeight: FontWeight.w700);
}

extension VGTextStyleColor on TextStyle {
  TextStyle withColor(Color color) => copyWith(color: color);
}
