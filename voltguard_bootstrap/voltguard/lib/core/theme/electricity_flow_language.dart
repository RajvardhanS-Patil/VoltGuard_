import 'dart:ui';

import 'color_tokens.dart';

// ─────────────────────────────────────────────────────────────────────────────
// VoltGuard Design System — Electricity Flow Visual Language
//
// This file defines the VISUAL VOCABULARY for representing electricity flow
// through the grid. It does NOT contain renderers (those live in the
// digital_twin and incident_replay features) — it defines the RULES and
// TOKENS that every renderer must follow.
//
// ╔═══════════════════════════════════════════════════════════════════════════╗
// ║                         VISUAL ENCODING SPEC                            ║
// ╠═══════════════════════════════════════════════════════════════════════════╣
// ║                                                                         ║
// ║  Flow State        Color          Line     Dash       Animation         ║
// ║  ─────────────────────────────────────────────────────────────────────   ║
// ║  Normal            Emerald        Solid    None       Steady pulse      ║
// ║  High Consumption  Cyan           Solid    None       Bright pulse      ║
// ║  Suspicious        Amber          Dashed   8/4       Faster pulse      ║
// ║  Theft             Red            Dashed   4/4       Rapid strobe      ║
// ║  Offline           Gray           Dotted   2/6       None (static)     ║
// ║                                                                         ║
// ║  Glow halo radius scales with anomaly score (0.0–1.0).                 ║
// ║  Line thickness scales with load percentage (0%–150%+).                ║
// ║  Dash animation direction = direction of power flow.                   ║
// ║                                                                         ║
// ╚═══════════════════════════════════════════════════════════════════════════╝
// ─────────────────────────────────────────────────────────────────────────────

/// The five canonical states of electricity flow through a metered node.
enum FlowState {
  normal,
  highConsumption,
  suspicious,
  theft,
  offline,
}

/// Visual properties for a given flow state. Used by CustomPainters in the
/// Digital Twin and Incident Replay features.
class FlowVisualSpec {
  const FlowVisualSpec({
    required this.color,
    required this.lineStyle,
    required this.dashPattern,
    required this.pulseSpeed,
    required this.glowIntensity,
  });

  /// The semantic color for this flow state.
  final Color color;

  /// Line rendering style.
  final FlowLineStyle lineStyle;

  /// Dash pattern as [dash, gap] pairs in logical pixels.
  /// Empty list = solid line.
  final List<double> dashPattern;

  /// Animation speed multiplier (1.0 = normal, 2.0 = double speed).
  /// 0.0 = no animation (static).
  final double pulseSpeed;

  /// Glow halo intensity (0.0 = no glow, 1.0 = maximum glow).
  final double glowIntensity;
}

enum FlowLineStyle { solid, dashed, dotted }

/// Master lookup table — the single source of truth for how each flow
/// state is rendered across the entire app.
class ElectricityFlowLanguage {
  ElectricityFlowLanguage._();

  static const Map<FlowState, FlowVisualSpec> specs = {
    FlowState.normal: FlowVisualSpec(
      color: VGColors.flowNormal,
      lineStyle: FlowLineStyle.solid,
      dashPattern: [],
      pulseSpeed: 1.0,
      glowIntensity: 0.3,
    ),
    FlowState.highConsumption: FlowVisualSpec(
      color: VGColors.flowHighConsumption,
      lineStyle: FlowLineStyle.solid,
      dashPattern: [],
      pulseSpeed: 1.2,
      glowIntensity: 0.5,
    ),
    FlowState.suspicious: FlowVisualSpec(
      color: VGColors.flowSuspicious,
      lineStyle: FlowLineStyle.dashed,
      dashPattern: [8.0, 4.0],
      pulseSpeed: 1.6,
      glowIntensity: 0.6,
    ),
    FlowState.theft: FlowVisualSpec(
      color: VGColors.flowTheft,
      lineStyle: FlowLineStyle.dashed,
      dashPattern: [4.0, 4.0],
      pulseSpeed: 2.5,
      glowIntensity: 0.9,
    ),
    FlowState.offline: FlowVisualSpec(
      color: VGColors.flowOffline,
      lineStyle: FlowLineStyle.dotted,
      dashPattern: [2.0, 6.0],
      pulseSpeed: 0.0,
      glowIntensity: 0.0,
    ),
  };

  /// Retrieve the visual spec for a flow state.
  static FlowVisualSpec specFor(FlowState state) => specs[state]!;

  // ── Line Thickness Scale ────────────────────────────────────────────────
  // Thickness encodes load level relative to nominal capacity.

  /// Minimum line width (near-zero load or offline).
  static const double lineWidthMin = 1.0;

  /// Nominal line width (≈ 100 % rated load).
  static const double lineWidthNominal = 2.0;

  /// Maximum line width (≥ 150 % overload / theft).
  static const double lineWidthMax = 4.0;

  /// Map a load factor (0.0 = no load, 1.0 = rated, 1.5+ = overload)
  /// to a line width.
  static double lineWidthForLoad(double loadFactor) {
    final clamped = loadFactor.clamp(0.0, 2.0);
    return lineWidthMin + (lineWidthMax - lineWidthMin) * (clamped / 2.0);
  }

  // ── Glow Halo Scale ──────────────────────────────────────────────────────
  // Anomaly score (0.0 = normal, 1.0 = confirmed theft) maps to glow radius.

  /// Minimum glow blur radius.
  static const double glowRadiusMin = 0.0;

  /// Maximum glow blur radius.
  static const double glowRadiusMax = 24.0;

  /// Map an anomaly score to a glow blur radius.
  static double glowRadiusForAnomaly(double anomalyScore) {
    final clamped = anomalyScore.clamp(0.0, 1.0);
    return glowRadiusMin + (glowRadiusMax - glowRadiusMin) * clamped;
  }

  // ── Direction Encoding ───────────────────────────────────────────────────
  // Animated dash offset moves in the direction of power flow:
  //   • Transformer → House = downstream (positive offset)
  //   • House → Transformer = reverse flow / back-feed (negative offset)
  //   • No flow (offline) = static (zero offset)
}
