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

  /// 48 / 56 — Hero metric on the dashboard (e.g. total kWh recovered).
  static const TextStyle displayLg = TextStyle(
    fontSize: 48,
    height: 56 / 48,
    fontWeight: FontWeight.w700,
    letterSpacing: -1.2,
  );

  /// 36 / 44 — Section header, modal titles.
  static const TextStyle displaySm = TextStyle(
    fontSize: 36,
    height: 44 / 36,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.8,
  );

  /// 30 / 36 — Page title.
  static const TextStyle headingLg = TextStyle(
    fontSize: 30,
    height: 36 / 30,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.5,
  );

  /// 24 / 32 — Card group title.
  static const TextStyle headingMd = TextStyle(
    fontSize: 24,
    height: 32 / 24,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.3,
  );

  /// 20 / 28 — Card title, dialog heading.
  static const TextStyle headingSm = TextStyle(
    fontSize: 20,
    height: 28 / 20,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.2,
  );

  /// 18 / 24 — Emphasized body, section sub-header.
  static const TextStyle titleLg = TextStyle(
    fontSize: 18,
    height: 24 / 18,
    fontWeight: FontWeight.w600,
    letterSpacing: 0,
  );

  /// 16 / 22 — Default card title, nav item.
  static const TextStyle titleMd = TextStyle(
    fontSize: 16,
    height: 22 / 16,
    fontWeight: FontWeight.w600,
    letterSpacing: 0,
  );

  /// 14 / 20 — Primary body text.
  static const TextStyle bodyLg = TextStyle(
    fontSize: 14,
    height: 20 / 14,
    fontWeight: FontWeight.w400,
    letterSpacing: 0,
  );

  /// 13 / 18 — Compact body text, table cells.
  static const TextStyle bodyMd = TextStyle(
    fontSize: 13,
    height: 18 / 13,
    fontWeight: FontWeight.w400,
    letterSpacing: 0,
  );

  /// 12 / 16 — Captions, labels, metadata.
  static const TextStyle caption = TextStyle(
    fontSize: 12,
    height: 16 / 12,
    fontWeight: FontWeight.w400,
    letterSpacing: 0.1,
  );

  /// 11 / 14 — Micro labels, badge text, chart axis ticks.
  static const TextStyle micro = TextStyle(
    fontSize: 11,
    height: 14 / 11,
    fontWeight: FontWeight.w500,
    letterSpacing: 0.2,
  );

  // ── Weight Variants ──────────────────────────────────────────────────────
  // These produce a new TextStyle; callers use them as:
  //   `VGTypography.bodyLg.medium`

  // Extension methods below.

  // ── Monospace Styles ─────────────────────────────────────────────────────
  // Used for meter readings, kWh values, timestamps, and any numeric
  // readout that benefits from tabular (fixed-width) alignment.

  /// Large mono — hero KPI value.
  static const TextStyle monoLg = TextStyle(
    fontSize: 32,
    height: 40 / 32,
    fontWeight: FontWeight.w700,
    fontFeatures: [FontFeature.tabularFigures()],
    letterSpacing: -0.5,
  );

  /// Medium mono — card metric value.
  static const TextStyle monoMd = TextStyle(
    fontSize: 20,
    height: 28 / 20,
    fontWeight: FontWeight.w600,
    fontFeatures: [FontFeature.tabularFigures()],
    letterSpacing: 0,
  );

  /// Small mono — table cells, timestamps.
  static const TextStyle monoSm = TextStyle(
    fontSize: 13,
    height: 18 / 13,
    fontWeight: FontWeight.w500,
    fontFeatures: [FontFeature.tabularFigures()],
    letterSpacing: 0.3,
  );

  /// Micro mono — chart axis values.
  static const TextStyle monoXs = TextStyle(
    fontSize: 11,
    height: 14 / 11,
    fontWeight: FontWeight.w400,
    fontFeatures: [FontFeature.tabularFigures()],
    letterSpacing: 0.3,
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
