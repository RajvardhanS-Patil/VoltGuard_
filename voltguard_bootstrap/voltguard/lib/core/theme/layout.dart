import 'spacing.dart';

// ─────────────────────────────────────────────────────────────────────────────
// VoltGuard Design System — Dashboard Layout Rules
//
// Layout philosophy (Palantir × Linear):
//   • 12-column fluid grid for dashboards — adapts from 1-col mobile to
//     full 12-col widescreen without breakpoint cliffs.
//   • Sidebar + content split — persistent nav rail (collapsed 64 px,
//     expanded 240 px) with a fluid content area.
//   • Information density > whitespace. Every pixel must earn its place.
//     Padding is generous enough for readability, tight enough for density.
//   • Cards flow in a CSS-grid–style layout with fixed gutter and
//     responsive column spans.
//
// This file defines RULES (constants, breakpoints, helper values).
// Actual layout widgets live in the shell feature.
// ─────────────────────────────────────────────────────────────────────────────

class VGLayout {
  VGLayout._();

  // ── Grid System ──────────────────────────────────────────────────────────

  /// Number of virtual columns in the dashboard grid.
  static const int gridColumns = 12;

  /// Gutter between grid cells — standard density.
  static const double gridGutter = VGSpacing.lg; // 16

  /// Gutter between grid cells — compact (mobile / dense toggle).
  static const double gridGutterCompact = VGSpacing.md; // 12

  // ── Sidebar ──────────────────────────────────────────────────────────────

  /// Nav rail width when collapsed (icon-only).
  static const double sidebarCollapsed = 64.0;

  /// Nav rail width when expanded (icon + label).
  static const double sidebarExpanded = 240.0;

  /// Transition between collapsed and expanded (see VGMotion.slow).
  // Duration is in motion.dart — this constant just documents the intent.

  // ── App Shell ────────────────────────────────────────────────────────────

  /// Top app bar / header height.
  static const double headerHeight = 56.0;

  /// Bottom nav bar height (mobile only).
  static const double bottomNavHeight = 64.0;

  /// Content area max width on ultra-wide screens.
  /// Beyond this, content centers and margins grow.
  static const double contentMaxWidth = 1440.0;

  /// Page-level horizontal padding.
  static const double pageHorizontalPadding = VGSpacing.xxl; // 24

  /// Page-level horizontal padding on mobile.
  static const double pageHorizontalPaddingMobile = VGSpacing.lg; // 16

  // ── Card Dimensions ──────────────────────────────────────────────────────

  /// Minimum card height — prevents cards from collapsing too small.
  static const double cardMinHeight = 120.0;

  /// Standard KPI card height — keeps the top metric row uniform.
  static const double kpiCardHeight = 140.0;

  /// Chart card minimum height — enough for a readable fl_chart.
  static const double chartCardMinHeight = 280.0;

  /// Digital Twin canvas minimum height.
  static const double twinCanvasMinHeight = 400.0;

  // ── Breakpoints ──────────────────────────────────────────────────────────
  // Mobile-first. Feature code should read:
  //   `if (MediaQuery.sizeOf(context).width >= VGLayout.breakpointMd) { ... }`

  /// Compact phone (< 600).
  static const double breakpointSm = 600.0;

  /// Tablet / small desktop (≥ 600).
  static const double breakpointMd = 900.0;

  /// Desktop (≥ 900).
  static const double breakpointLg = 1200.0;

  /// Widescreen (≥ 1200).
  static const double breakpointXl = 1440.0;

  // ── Responsive Column Spans ──────────────────────────────────────────────
  // Suggested column spans for common card types at each breakpoint tier.
  //
  //  Card Type       │  Sm (1-col) │  Md (6-col) │  Lg (12-col)
  //  ─────────────────┼─────────────┼─────────────┼──────────────
  //  KPI tile         │     12      │      3      │      2
  //  Chart card       │     12      │      6      │      4
  //  Twin canvas      │     12      │     12      │      8
  //  Incident list    │     12      │      6      │      4
  //  Detail panel     │     12      │     12      │      4
  //
  // These are guidelines, not enforced — feature screens may deviate.

  // ── Density Modes ────────────────────────────────────────────────────────

  /// Scale factor for compact density (tighter padding, smaller fonts).
  static const double densityCompact = 0.85;

  /// Scale factor for comfortable density (default).
  static const double densityComfortable = 1.0;

  /// Scale factor for spacious density (accessibility / presentations).
  static const double densitySpacious = 1.15;
}
