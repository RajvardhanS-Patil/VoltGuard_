import 'package:flutter/material.dart';

import 'color_tokens.dart';

// ─────────────────────────────────────────────────────────────────────────────
// VoltGuard Design System — Shadows & Glows
//
// On a near-black canvas, traditional drop-shadows are invisible.
// VoltGuard replaces them with COLORED GLOW halos:
//   • Subtle glow = elevated surface
//   • Accent glow = interactive / focused element
//   • State glow  = communicates flow-state or severity
//
// This directly supports the "energy command center" motif — elements that
// matter literally glow, like indicators on a control panel.
// ─────────────────────────────────────────────────────────────────────────────

class VGShadows {
  VGShadows._();

  // ── Elevation Shadows (neutral) ──────────────────────────────────────────
  // Subtle black-based shadows for basic surface elevation.

  static const List<BoxShadow> sm = [
    BoxShadow(
      color: Color(0x1A000000),
      blurRadius: 4,
      offset: Offset(0, 1),
    ),
  ];

  static const List<BoxShadow> md = [
    BoxShadow(
      color: Color(0x26000000),
      blurRadius: 12,
      offset: Offset(0, 4),
    ),
  ];

  static const List<BoxShadow> lg = [
    BoxShadow(
      color: Color(0x33000000),
      blurRadius: 24,
      offset: Offset(0, 8),
    ),
  ];

  // ── Glow Shadows (colored) ───────────────────────────────────────────────
  // No offset — purely radial glow. Used for focused/active states,
  // status indicators, and the Digital Twin's anomaly halos.

  /// Primary blue glow — focused inputs, selected cards.
  static const List<BoxShadow> glowPrimary = [
    BoxShadow(
      color: VGColors.glowPrimary,
      blurRadius: 20,
      spreadRadius: 0,
    ),
  ];

  /// Cyan energy glow — active power flow, real-time data highlights.
  static const List<BoxShadow> glowCyan = [
    BoxShadow(
      color: VGColors.glowCyan,
      blurRadius: 20,
      spreadRadius: 0,
    ),
  ];

  /// Danger glow — theft detected, critical anomalies.
  static const List<BoxShadow> glowDanger = [
    BoxShadow(
      color: VGColors.glowDanger,
      blurRadius: 20,
      spreadRadius: 0,
    ),
  ];

  /// Success glow — healthy nodes, resolved incidents.
  static const List<BoxShadow> glowSuccess = [
    BoxShadow(
      color: VGColors.glowSuccess,
      blurRadius: 20,
      spreadRadius: 0,
    ),
  ];

  /// Warning glow — suspicious activity, medium-risk.
  static const List<BoxShadow> glowWarning = [
    BoxShadow(
      color: VGColors.glowWarning,
      blurRadius: 20,
      spreadRadius: 0,
    ),
  ];

  // ── Intensity Variants ───────────────────────────────────────────────────

  /// Soft glow — idle / ambient state.
  static List<BoxShadow> glowSoft(Color color) => [
    BoxShadow(
      color: color.withValues(alpha: 0.12),
      blurRadius: 12,
      spreadRadius: 0,
    ),
  ];

  /// Medium glow — hover / focused.
  static List<BoxShadow> glowMedium(Color color) => [
    BoxShadow(
      color: color.withValues(alpha: 0.25),
      blurRadius: 20,
      spreadRadius: 0,
    ),
  ];

  /// Intense glow — active / anomaly pulse peak.
  static List<BoxShadow> glowIntense(Color color) => [
    BoxShadow(
      color: color.withValues(alpha: 0.40),
      blurRadius: 32,
      spreadRadius: 4,
    ),
  ];

  // ── Combined (elevation + glow) ──────────────────────────────────────────
  // For hero cards that need both depth AND status glow.

  /// Elevated card with primary glow halo.
  static const List<BoxShadow> heroCard = [
    BoxShadow(
      color: Color(0x33000000),
      blurRadius: 24,
      offset: Offset(0, 8),
    ),
    BoxShadow(
      color: VGColors.glowPrimary,
      blurRadius: 40,
      spreadRadius: -4,
    ),
  ];
}
