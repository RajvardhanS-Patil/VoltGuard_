import 'dart:ui';

import 'color_tokens.dart';
import 'electricity_flow_language.dart';

// ─────────────────────────────────────────────────────────────────────────────
// VoltGuard Design System — Digital Twin Visual Language
//
// The Digital Twin is VoltGuard's flagship visualization: a real-time
// interactive schematic of the electrical grid topology. This file defines
// the VISUAL RULES for rendering every element in the Twin.
//
// ╔═══════════════════════════════════════════════════════════════════════════╗
// ║                          NODE VISUAL SPEC                               ║
// ╠═══════════════════════════════════════════════════════════════════════════╣
// ║                                                                         ║
// ║  Node Type      Shape       Size   Icon              Z-Order            ║
// ║  ─────────────────────────────────────────────────────────────────────   ║
// ║  Transformer    Hexagon     32×32  ⚡ (bolt)          3 (top)           ║
// ║  Feeder         Circle      20×20  ─── (line)        2 (mid)           ║
// ║  House          Sq-Round    14×14  🏠 (house)        1 (base)          ║
// ║  Cluster        Dashed-Rect auto   count badge       0 (background)    ║
// ║                                                                         ║
// ║  Node visual states:                                                    ║
// ║    • Idle:       surface2 fill, borderSubtle stroke, no glow            ║
// ║    • Active:     flow-color fill at 15%, flow-color stroke, soft glow   ║
// ║    • Anomalous:  flow-color fill at 25%, flow-color stroke, intense     ║
// ║                  glow pulsing at heartbeat rate                          ║
// ║    • Selected:   primary stroke (3px), primary glow, scale 1.1          ║
// ║    • Hovered:    surfaceHover fill, borderStrong stroke                 ║
// ║    • Offline:    offline fill at 10%, offline stroke, no glow, 60%      ║
// ║                  opacity                                                ║
// ║                                                                         ║
// ╚═══════════════════════════════════════════════════════════════════════════╝
// ─────────────────────────────────────────────────────────────────────────────

/// Types of nodes in the grid topology.
enum TwinNodeType { transformer, feeder, house, cluster }

/// Visual states a node can be in. Multiple states can coexist (e.g. a
/// node can be both `anomalous` AND `selected`). Resolution order when
/// they conflict: selected > anomalous > active > hovered > idle.
enum TwinNodeState { idle, active, anomalous, selected, hovered, offline }

// ═══════════════════════════════════════════════════════════════════════════════
// Node Geometry
// ═══════════════════════════════════════════════════════════════════════════════

class TwinNodeGeometry {
  const TwinNodeGeometry({
    required this.shape,
    required this.size,
    required this.borderWidth,
    required this.selectedBorderWidth,
  });

  final TwinNodeShape shape;
  final double size;
  final double borderWidth;
  final double selectedBorderWidth;
}

enum TwinNodeShape { hexagon, circle, roundedSquare, dashedRect }

class DigitalTwinLanguage {
  DigitalTwinLanguage._();

  // ── Node Geometry ──────────────────────────────────────────────────────────

  static const Map<TwinNodeType, TwinNodeGeometry> nodeGeometry = {
    TwinNodeType.transformer: TwinNodeGeometry(
      shape: TwinNodeShape.hexagon,
      size: 32.0,
      borderWidth: 2.0,
      selectedBorderWidth: 3.0,
    ),
    TwinNodeType.feeder: TwinNodeGeometry(
      shape: TwinNodeShape.circle,
      size: 20.0,
      borderWidth: 1.5,
      selectedBorderWidth: 2.5,
    ),
    TwinNodeType.house: TwinNodeGeometry(
      shape: TwinNodeShape.roundedSquare,
      size: 14.0,
      borderWidth: 1.5,
      selectedBorderWidth: 2.5,
    ),
    TwinNodeType.cluster: TwinNodeGeometry(
      shape: TwinNodeShape.dashedRect,
      size: 0, // auto-sized to content
      borderWidth: 1.0,
      selectedBorderWidth: 1.5,
    ),
  };

  // ── Node Fill Colors by State ─────────────────────────────────────────────

  /// Fill color for a node in a given state + flow state.
  static Color nodeFill(TwinNodeState state, FlowState flow) {
    switch (state) {
      case TwinNodeState.idle:
        return VGColors.surface2;
      case TwinNodeState.active:
        return ElectricityFlowLanguage.specFor(flow)
            .color
            .withValues(alpha: 0.15);
      case TwinNodeState.anomalous:
        return ElectricityFlowLanguage.specFor(flow)
            .color
            .withValues(alpha: 0.25);
      case TwinNodeState.selected:
        return VGColors.primaryMuted;
      case TwinNodeState.hovered:
        return VGColors.surfaceHover;
      case TwinNodeState.offline:
        return VGColors.flowOffline.withValues(alpha: 0.10);
    }
  }

  /// Stroke color for a node in a given state + flow state.
  static Color nodeStroke(TwinNodeState state, FlowState flow) {
    switch (state) {
      case TwinNodeState.idle:
        return VGColors.borderSubtle;
      case TwinNodeState.active:
      case TwinNodeState.anomalous:
        return ElectricityFlowLanguage.specFor(flow).color;
      case TwinNodeState.selected:
        return VGColors.primary;
      case TwinNodeState.hovered:
        return VGColors.borderStrong;
      case TwinNodeState.offline:
        return VGColors.flowOffline;
    }
  }

  // ── Node Glow ──────────────────────────────────────────────────────────────

  /// Glow blur radius for a node in a given state.
  static double nodeGlowRadius(TwinNodeState state, double anomalyScore) {
    switch (state) {
      case TwinNodeState.idle:
      case TwinNodeState.hovered:
      case TwinNodeState.offline:
        return 0.0;
      case TwinNodeState.active:
        return 6.0;
      case TwinNodeState.anomalous:
        return ElectricityFlowLanguage.glowRadiusForAnomaly(anomalyScore);
      case TwinNodeState.selected:
        return 12.0;
    }
  }

  /// Overall opacity modifier (offline nodes are dimmed).
  static double nodeOpacity(TwinNodeState state) {
    return state == TwinNodeState.offline ? 0.6 : 1.0;
  }

  // ── Edge / Connection Rendering ────────────────────────────────────────────

  /// Edge (connection line) color when no data is flowing.
  static const Color edgeIdle = VGColors.borderDefault;

  /// Edge color when data is flowing — takes the flow state color.
  static Color edgeActive(FlowState flow) =>
      ElectricityFlowLanguage.specFor(flow).color;

  /// Edge line width when idle.
  static const double edgeWidthIdle = 1.0;

  /// Edge line width when carrying flow (uses the flow language scale).
  static double edgeWidthActive(double loadFactor) =>
      ElectricityFlowLanguage.lineWidthForLoad(loadFactor);

  // ── Selection Ring ─────────────────────────────────────────────────────────

  /// The selection ring is a pulsing circle/shape around the selected node.
  static const Color selectionRingColor = VGColors.primary;
  static const double selectionRingWidth = 3.0;
  static const double selectionRingGap = 4.0; // gap between node edge and ring

  // ── Zoom Levels ────────────────────────────────────────────────────────────
  // Different detail levels render at different zoom scales.

  /// Below this zoom, individual houses collapse into cluster badges.
  static const double zoomCollapseThreshold = 0.4;

  /// Above this zoom, full detail labels appear on every node.
  static const double zoomDetailThreshold = 1.2;

  /// Default zoom level when the Twin first loads.
  static const double zoomDefault = 0.8;

  /// Min/max zoom bounds.
  static const double zoomMin = 0.2;
  static const double zoomMax = 3.0;

  // ── Canvas ─────────────────────────────────────────────────────────────────

  /// Background color of the Digital Twin canvas.
  static const Color canvasBackground = VGColors.canvas;

  /// Subtle grid pattern spacing (for spatial reference).
  static const double gridPatternSpacing = 40.0;

  /// Grid pattern line color.
  static const Color gridPatternColor = Color(0x08FFFFFF); // 3 %

  // ── Labels ─────────────────────────────────────────────────────────────────

  /// Label background (semi-transparent dark chip behind text).
  static Color labelBackground = VGColors.surface2.withValues(alpha: 0.9);

  /// Label text color.
  static const Color labelText = VGColors.textSecondary;

  /// Label font size.
  static const double labelFontSize = 10.0;
}
