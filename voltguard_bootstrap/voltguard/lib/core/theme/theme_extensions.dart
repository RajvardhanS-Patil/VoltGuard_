import 'package:flutter/material.dart';

import 'color_tokens.dart';

// ─────────────────────────────────────────────────────────────────────────────
// VoltGuard Design System — Theme Extensions
//
// Custom ThemeExtensions carry domain-specific color semantics that Material's
// ColorScheme doesn't cover. Feature code accesses them via the convenience
// extensions on BuildContext defined at the bottom of this file:
//
//   context.flowColors.theft
//   context.riskColors.critical
//   context.surfaceColors.card
//
// Each extension supports lerp() for smooth theme transitions.
// ─────────────────────────────────────────────────────────────────────────────

// ═══════════════════════════════════════════════════════════════════════════════
// 1. Flow State Colors
// ═══════════════════════════════════════════════════════════════════════════════

/// Semantic colors for the five electricity flow states.
/// Drives the Digital Twin node coloring, incident badges, and dashboard
/// health indicators.
class FlowStateColors extends ThemeExtension<FlowStateColors> {
  const FlowStateColors({
    required this.normal,
    required this.highConsumption,
    required this.suspicious,
    required this.theft,
    required this.offline,
  });

  final Color normal;
  final Color highConsumption;
  final Color suspicious;
  final Color theft;
  final Color offline;

  /// Dark theme palette (primary target).
  static const dark = FlowStateColors(
    normal:          VGColors.flowNormal,
    highConsumption: VGColors.flowHighConsumption,
    suspicious:      VGColors.flowSuspicious,
    theft:           VGColors.flowTheft,
    offline:         VGColors.flowOffline,
  );

  /// Light theme palette (secondary — kept for completeness).
  static const light = FlowStateColors(
    normal:          Color(0xFF059669),
    highConsumption: Color(0xFF0891B2),
    suspicious:      Color(0xFFD97706),
    theft:           Color(0xFFDC2626),
    offline:         Color(0xFF9CA3AF),
  );

  @override
  FlowStateColors copyWith({
    Color? normal,
    Color? highConsumption,
    Color? suspicious,
    Color? theft,
    Color? offline,
  }) =>
      FlowStateColors(
        normal: normal ?? this.normal,
        highConsumption: highConsumption ?? this.highConsumption,
        suspicious: suspicious ?? this.suspicious,
        theft: theft ?? this.theft,
        offline: offline ?? this.offline,
      );

  @override
  FlowStateColors lerp(ThemeExtension<FlowStateColors>? other, double t) {
    if (other is! FlowStateColors) return this;
    return FlowStateColors(
      normal: Color.lerp(normal, other.normal, t)!,
      highConsumption: Color.lerp(highConsumption, other.highConsumption, t)!,
      suspicious: Color.lerp(suspicious, other.suspicious, t)!,
      theft: Color.lerp(theft, other.theft, t)!,
      offline: Color.lerp(offline, other.offline, t)!,
    );
  }
}

// ═══════════════════════════════════════════════════════════════════════════════
// 2. Risk Tier Colors
// ═══════════════════════════════════════════════════════════════════════════════

/// Four-band severity colors for anomaly scores, health gauges, and risk
/// badges.
class RiskTierColors extends ThemeExtension<RiskTierColors> {
  const RiskTierColors({
    required this.low,
    required this.medium,
    required this.high,
    required this.critical,
  });

  final Color low;
  final Color medium;
  final Color high;
  final Color critical;

  static const standard = RiskTierColors(
    low:      VGColors.riskLow,
    medium:   VGColors.riskMedium,
    high:     VGColors.riskHigh,
    critical: VGColors.riskCritical,
  );

  @override
  RiskTierColors copyWith({
    Color? low,
    Color? medium,
    Color? high,
    Color? critical,
  }) =>
      RiskTierColors(
        low: low ?? this.low,
        medium: medium ?? this.medium,
        high: high ?? this.high,
        critical: critical ?? this.critical,
      );

  @override
  RiskTierColors lerp(ThemeExtension<RiskTierColors>? other, double t) {
    if (other is! RiskTierColors) return this;
    return RiskTierColors(
      low: Color.lerp(low, other.low, t)!,
      medium: Color.lerp(medium, other.medium, t)!,
      high: Color.lerp(high, other.high, t)!,
      critical: Color.lerp(critical, other.critical, t)!,
    );
  }
}

// ═══════════════════════════════════════════════════════════════════════════════
// 3. Surface Colors
// ═══════════════════════════════════════════════════════════════════════════════

/// Named surface tokens for the dark surface hierarchy, so feature code
/// reads `context.surfaceColors.card` instead of `VGColors.surface1`.
class SurfaceColors extends ThemeExtension<SurfaceColors> {
  const SurfaceColors({
    required this.canvas,
    required this.page,
    required this.card,
    required this.cardElevated,
    required this.overlay,
    required this.hover,
  });

  final Color canvas;
  final Color page;
  final Color card;
  final Color cardElevated;
  final Color overlay;
  final Color hover;

  static const dark = SurfaceColors(
    canvas:       VGColors.canvas,
    page:         VGColors.surface0,
    card:         VGColors.surface1,
    cardElevated: VGColors.surface2,
    overlay:      VGColors.surface3,
    hover:        VGColors.surfaceHover,
  );

  static const light = SurfaceColors(
    canvas:       Color(0xFFF8F9FB),
    page:         Color(0xFFFFFFFF),
    card:         Color(0xFFF4F5F7),
    cardElevated: Color(0xFFFFFFFF),
    overlay:      Color(0xFFFFFFFF),
    hover:        Color(0xFFEEEFF2),
  );

  @override
  SurfaceColors copyWith({
    Color? canvas,
    Color? page,
    Color? card,
    Color? cardElevated,
    Color? overlay,
    Color? hover,
  }) =>
      SurfaceColors(
        canvas: canvas ?? this.canvas,
        page: page ?? this.page,
        card: card ?? this.card,
        cardElevated: cardElevated ?? this.cardElevated,
        overlay: overlay ?? this.overlay,
        hover: hover ?? this.hover,
      );

  @override
  SurfaceColors lerp(ThemeExtension<SurfaceColors>? other, double t) {
    if (other is! SurfaceColors) return this;
    return SurfaceColors(
      canvas: Color.lerp(canvas, other.canvas, t)!,
      page: Color.lerp(page, other.page, t)!,
      card: Color.lerp(card, other.card, t)!,
      cardElevated: Color.lerp(cardElevated, other.cardElevated, t)!,
      overlay: Color.lerp(overlay, other.overlay, t)!,
      hover: Color.lerp(hover, other.hover, t)!,
    );
  }
}

// ═══════════════════════════════════════════════════════════════════════════════
// 4. Border Colors
// ═══════════════════════════════════════════════════════════════════════════════

/// Named border tokens so callers don't reach for raw opacity values.
class BorderColors extends ThemeExtension<BorderColors> {
  const BorderColors({
    required this.subtle,
    required this.defaultBorder,
    required this.strong,
  });

  final Color subtle;
  final Color defaultBorder;
  final Color strong;

  static const dark = BorderColors(
    subtle:        VGColors.borderSubtle,
    defaultBorder: VGColors.borderDefault,
    strong:        VGColors.borderStrong,
  );

  static const light = BorderColors(
    subtle:        Color(0x0D000000),
    defaultBorder: Color(0x14000000),
    strong:        Color(0x1F000000),
  );

  @override
  BorderColors copyWith({
    Color? subtle,
    Color? defaultBorder,
    Color? strong,
  }) =>
      BorderColors(
        subtle: subtle ?? this.subtle,
        defaultBorder: defaultBorder ?? this.defaultBorder,
        strong: strong ?? this.strong,
      );

  @override
  BorderColors lerp(ThemeExtension<BorderColors>? other, double t) {
    if (other is! BorderColors) return this;
    return BorderColors(
      subtle: Color.lerp(subtle, other.subtle, t)!,
      defaultBorder: Color.lerp(defaultBorder, other.defaultBorder, t)!,
      strong: Color.lerp(strong, other.strong, t)!,
    );
  }
}

// ═══════════════════════════════════════════════════════════════════════════════
// BuildContext Convenience Accessors
// ═══════════════════════════════════════════════════════════════════════════════

extension VGThemeContextX on BuildContext {
  FlowStateColors get flowColors =>
      Theme.of(this).extension<FlowStateColors>()!;

  RiskTierColors get riskColors =>
      Theme.of(this).extension<RiskTierColors>()!;

  SurfaceColors get surfaceColors =>
      Theme.of(this).extension<SurfaceColors>()!;

  BorderColors get borderColors =>
      Theme.of(this).extension<BorderColors>()!;
}
