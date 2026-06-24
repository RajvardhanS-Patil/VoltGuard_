// ─────────────────────────────────────────────────────────────────────────────
// VoltGuard Design System — Spacing Scale
//
// Base unit: 4 px. Every spatial dimension in the app should be a multiple of
// the base unit (or one of the named tokens below). This guarantees a
// consistent vertical / horizontal rhythm across Dashboard grids, card
// padding, and form layouts.
//
// Usage:  `SizedBox(height: VGSpacing.md)`
//         `EdgeInsets.all(VGSpacing.lg)`
// ─────────────────────────────────────────────────────────────────────────────

class VGSpacing {
  VGSpacing._();

  /// Base unit — every token is a multiple of this.
  static const double base = 4.0;

  // ── Named Scale ──────────────────────────────────────────────────────────

  static const double xxs  =  2.0;  // 0.5×
  static const double xs   =  4.0;  // 1×
  static const double sm   =  8.0;  // 2×
  static const double md   = 12.0;  // 3×
  static const double lg   = 16.0;  // 4×
  static const double xl   = 20.0;  // 5×
  static const double xxl  = 24.0;  // 6×
  static const double xxxl = 32.0;  // 8×

  // ── Section-Level ────────────────────────────────────────────────────────
  // For page margins, section gaps, and dashboard grid gutters.

  static const double sectionSm = 40.0;  // 10×
  static const double sectionMd = 48.0;  // 12×
  static const double sectionLg = 64.0;  // 16×
  static const double sectionXl = 80.0;  // 20×
  static const double pageEdge  = 96.0;  // 24×

  // ── Semantic Aliases ─────────────────────────────────────────────────────
  // Feature code should prefer these over raw values so intent is clear.

  /// Padding inside a card body.
  static const double cardPadding = lg;

  /// Gap between icon and label in a row.
  static const double iconGap = sm;

  /// Vertical gap between stacked cards.
  static const double cardGap = md;

  /// Dashboard grid gutter (regular density).
  static const double gridGutter = lg;

  /// Dashboard grid gutter (compact / mobile).
  static const double gridGutterCompact = md;
}
