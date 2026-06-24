import 'package:flutter/material.dart';

import 'color_tokens.dart';

// ─────────────────────────────────────────────────────────────────────────────
// VoltGuard Design System — Gradients
//
// Gradients serve two purposes in VoltGuard:
//   1. Visual hierarchy — hero cards and CTAs use gradient fills to
//      separate them from the flat surface stack.
//   2. Data encoding — gauge sweeps and heatmap bands use gradients to
//      represent continuous scales (risk, load, time).
//
// All gradients use the same directional convention:
//   • Linear: top-left → bottom-right (default) or left → right
//   • Radial: center-out
//   • Sweep: clockwise from 12-o'clock
// ─────────────────────────────────────────────────────────────────────────────

class VGGradients {
  VGGradients._();

  // ── Brand ────────────────────────────────────────────────────────────────

  /// Primary brand gradient. Hero cards, primary CTAs, onboarding accents.
  static const LinearGradient brand = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF2563EB), Color(0xFF7C3AED)],
  );

  /// Horizontal variant for wide elements (app bars, banners).
  static const LinearGradient brandHorizontal = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [Color(0xFF2563EB), Color(0xFF7C3AED)],
  );

  // ── Energy ───────────────────────────────────────────────────────────────

  /// Cyan → Blue. Active energy flow, real-time data headers.
  static const LinearGradient energy = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF06B6D4), Color(0xFF3B82F6)],
  );

  /// Green → Cyan. Healthy grid / normal flow indicators.
  static const LinearGradient healthy = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [Color(0xFF34D399), Color(0xFF22D3EE)],
  );

  // ── Danger ───────────────────────────────────────────────────────────────

  /// Red → Orange. Theft alerts, critical anomaly cards.
  static const LinearGradient danger = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFDC2626), Color(0xFFF97316)],
  );

  /// Amber → Orange. Warning-level anomalies.
  static const LinearGradient warning = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [Color(0xFFFBBF24), Color(0xFFFB923C)],
  );

  // ── Surface ──────────────────────────────────────────────────────────────

  /// Subtle depth gradient for panel backgrounds — avoids flat monotony.
  static const LinearGradient surfaceDepth = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [VGColors.surface0, VGColors.surface1],
  );

  /// Radial glow background — used behind the Digital Twin canvas to
  /// create a subtle "energy source" vignette at center.
  static const RadialGradient energyVignette = RadialGradient(
    center: Alignment.center,
    radius: 0.8,
    colors: [
      Color(0x0D3B82F6), // 5 % primary
      Color(0x00000000),  // transparent
    ],
  );

  // ── Data Encoding Gradients ──────────────────────────────────────────────

  /// Risk-tier sweep for circular gauges.
  /// Green (low) → Amber (medium) → Orange (high) → Red (critical).
  static const SweepGradient riskGauge = SweepGradient(
    startAngle: 0.0,
    endAngle: 3.14159 * 2,
    colors: [
      VGColors.riskLow,
      VGColors.riskMedium,
      VGColors.riskHigh,
      VGColors.riskCritical,
    ],
    stops: [0.0, 0.33, 0.66, 1.0],
  );

  /// Load-level linear gradient for horizontal progress bars.
  static const LinearGradient loadBar = LinearGradient(
    colors: [
      VGColors.flowNormal,
      VGColors.flowHighConsumption,
      VGColors.flowSuspicious,
      VGColors.flowTheft,
    ],
    stops: [0.0, 0.4, 0.7, 1.0],
  );

  // ── Utility ──────────────────────────────────────────────────────────────

  /// Gradient for card borders — renders as a shimmering accent edge.
  /// Wrap a card in a `Container` with this gradient as `decoration`,
  /// then inset a solid-color child with matching border radius.
  static const LinearGradient accentBorder = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFF3B82F6),
      Color(0xFF7C3AED),
      Color(0xFF22D3EE),
    ],
  );

  /// Fade-to-surface overlay for text truncation on cards.
  static LinearGradient fadeToSurface(Color surface) => LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [surface.withValues(alpha: 0.0), surface],
  );
}
