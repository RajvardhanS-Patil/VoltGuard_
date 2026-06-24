import 'package:flutter/material.dart';

// ─────────────────────────────────────────────────────────────────────────────
// VoltGuard Design System — Color Tokens
//
// Design DNA: Tesla Energy × Palantir Foundry × Linear × Apple
//
// Palette philosophy:
//   • Dark-first — every token is tuned for contrast on near-black canvas
//   • Surface hierarchy — 6 elevation levels via luminance, NOT drop-shadow
//   • Semantic over decorative — feature code reads `VGColors.flowTheft`,
//     never a raw hex literal
//   • Glow > shadow — on dark surfaces, colored glow replaces traditional
//     elevation shadows (matches the "energy command center" motif)
// ─────────────────────────────────────────────────────────────────────────────

class VGColors {
  VGColors._();

  // ── Canvas & Surface Hierarchy (darkest → lightest) ─────────────────────
  // Each step adds ~7-8 lightness units so the jump is perceptible but
  // never harsh. Think Linear's sidebar → content → popover progression.

  /// The void — deepest background behind everything. (Pure Black for Tesla/Foundry look)
  static const Color canvas       = Color(0xFF000000);

  /// Default page / scaffold background. (Very dark grey)
  static const Color surface0     = Color(0xFF090A0E);

  /// Cards, panels, list items.
  static const Color surface1     = Color(0xFF13151E);

  /// Elevated cards, modals, sheets.
  static const Color surface2     = Color(0xFF1B1D28);

  /// Popovers, dropdowns, command-palette.
  static const Color surface3     = Color(0xFF232632);

  /// Hover highlight on interactive surfaces.
  static const Color surfaceHover = Color(0xFF2B2E3C);

  // ── Borders ──────────────────────────────────────────────────────────────
  // Opacity-based so they adapt to any surface underneath.

  static const Color borderSubtle  = Color(0x0FFFFFFF); //  6 %
  static const Color borderDefault = Color(0x1AFFFFFF); // 10 %
  static const Color borderStrong  = Color(0x26FFFFFF); // 15 %

  // ── Text ─────────────────────────────────────────────────────────────────

  /// High-emphasis headings and primary body copy.
  static const Color textPrimary   = Color(0xFFF4F4F5);

  /// Secondary labels, descriptions.
  static const Color textSecondary = Color(0xFFA1A1AA);

  /// Tertiary hints, timestamps, helper text.
  static const Color textTertiary  = Color(0xFF71717A);

  /// Disabled / placeholder text.
  static const Color textDisabled  = Color(0xFF3F3F46);

  /// Text on colored / light surfaces.
  static const Color textInverse   = Color(0xFF09090B);

  // ── Brand / Primary — Electric Blue ─────────────────────────────────────
  // Derived from Linear's signature blue, shifted warmer to evoke
  // high-voltage electricity.

  static const Color primary       = Color(0xFF3B82F6);
  static const Color primaryHover  = Color(0xFF2563EB);
  static const Color primaryActive = Color(0xFF1D4ED8);
  static const Color primaryMuted  = Color(0x1A3B82F6); // 10 %
  static const Color primarySubtle = Color(0x0D3B82F6); //  5 %

  // ── Accent — Energy Cyan ────────────────────────────────────────────────
  // The "live energy" color. Used for active power flow, real-time data
  // pulses, and the Digital Twin's healthy-flow glow.

  static const Color accent       = Color(0xFF22D3EE);
  static const Color accentHover  = Color(0xFF06B6D4);
  static const Color accentMuted  = Color(0x1A22D3EE); // 10 %
  static const Color accentSubtle = Color(0x0D22D3EE); //  5 %

  // ── Semantic ─────────────────────────────────────────────────────────────

  static const Color success      = Color(0xFF34D399);
  static const Color successMuted = Color(0x1A34D399);
  static const Color warning      = Color(0xFFFBBF24);
  static const Color warningMuted = Color(0x1AFBBF24);
  static const Color danger       = Color(0xFFEF4444);
  static const Color dangerMuted  = Color(0x1AEF4444);
  static const Color info         = Color(0xFF60A5FA);
  static const Color infoMuted    = Color(0x1A60A5FA);

  // ── Flow States ──────────────────────────────────────────────────────────
  // The five canonical states of electricity flow through a metered node.
  // These directly drive the Digital Twin's node / edge color-coding.

  static const Color flowNormal          = Color(0xFF34D399);
  static const Color flowHighConsumption = Color(0xFF22D3EE);
  static const Color flowSuspicious      = Color(0xFFFBBF24);
  static const Color flowTheft           = Color(0xFFF87171);
  static const Color flowOffline         = Color(0xFF52525B);

  // ── Risk Tiers ───────────────────────────────────────────────────────────
  // Four-band severity scale for anomaly scoring, house risk badges, and
  // dashboard health gauges.

  static const Color riskLow      = Color(0xFF34D399);
  static const Color riskMedium   = Color(0xFFFBBF24);
  static const Color riskHigh     = Color(0xFFFB923C);
  static const Color riskCritical = Color(0xFFEF4444);

  // ── Glow Colors ──────────────────────────────────────────────────────────
  // Used for BoxShadow `color` on glowing cards, pulsing indicators, and
  // the Digital Twin's anomaly halos. 25 % base opacity — callers can
  // further modulate via `.withValues(alpha: )`.

  static const Color glowPrimary = Color(0x403B82F6);
  static const Color glowCyan    = Color(0x4022D3EE);
  static const Color glowDanger  = Color(0x40EF4444);
  static const Color glowSuccess = Color(0x4034D399);
  static const Color glowWarning = Color(0x40FBBF24);

  // ── Chart Palette ────────────────────────────────────────────────────────
  // A curated 6-color palette for fl_chart series that maintains contrast
  // against dark surfaces and avoids the flow-state palette to prevent
  // semantic confusion.

  static const List<Color> chartPalette = [
    Color(0xFF818CF8), // indigo-400
    Color(0xFF38BDF8), // sky-400
    Color(0xFFA78BFA), // violet-400
    Color(0xFF2DD4BF), // teal-400
    Color(0xFFFB923C), // orange-400
    Color(0xFFF472B6), // pink-400
  ];
}
