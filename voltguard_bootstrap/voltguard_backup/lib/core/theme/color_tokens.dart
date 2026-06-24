import 'package:flutter/material.dart';

// ─────────────────────────────────────────────────────────────────────────────
// VoltGuard Design System — Color Tokens
//
// Design DNA: Obsidian × Enterprise Utility Command Center
//
// Palette philosophy:
//   • Dark-first — every token is tuned for contrast on near-black canvas
//   • Surface hierarchy — 6 elevation levels via luminance, NOT drop-shadow
//   • Semantic over decorative — feature code reads `VGColors.flowTheft`,
//     never a raw hex literal
//   • Glow > shadow — on dark surfaces, colored glow replaces traditional
//     elevation shadows
// ─────────────────────────────────────────────────────────────────────────────

class VGColors {
  VGColors._();

  // ── Canvas & Surface Hierarchy (darkest → lightest) ─────────────────────

  /// The void — deepest background behind everything. (Obsidian #0a0a0a)
  static const Color canvas       = Color(0xFF0A0A0A);

  /// Default page / scaffold background.
  static const Color surface0     = Color(0xFF0A0A0A);

  /// Cards, panels, list items. (#171717)
  static const Color surface1     = Color(0xFF171717);

  /// Elevated cards, modals, sheets. (#1f1f1f)
  static const Color surface2     = Color(0xFF1F1F1F);

  /// Popovers, dropdowns, command-palette. (#262626)
  static const Color surface3     = Color(0xFF262626);

  /// Hover highlight on interactive surfaces.
  static const Color surfaceHover = Color(0xFF262626);

  // ── Borders ──────────────────────────────────────────────────────────────
  // Solid borders for strict enterprise UI

  static const Color borderSubtle  = Color(0xFF262626); //  surface-variant
  static const Color borderDefault = Color(0xFF404040); //  outline
  static const Color borderStrong  = Color(0xFF52525B);

  // ── Text ─────────────────────────────────────────────────────────────────

  /// High-emphasis headings and primary body copy.
  static const Color textPrimary   = Color(0xFFFFFFFF);

  /// Secondary labels, descriptions.
  static const Color textSecondary = Color(0xFFA3A3A3);

  /// Tertiary hints, timestamps, helper text.
  static const Color textTertiary  = Color(0xFF737373);

  /// Disabled / placeholder text.
  static const Color textDisabled  = Color(0xFF404040);

  /// Text on colored / light surfaces.
  static const Color textInverse   = Color(0xFF000000);

  // ── Brand / Primary — Cyan ─────────────────────────────────────
  // Enterprise utility primary accent

  static const Color primary       = Color(0xFFA8E8FF);
  static const Color primaryHover  = Color(0xFF3CD7FF);
  static const Color primaryActive = Color(0xFF00D4FF);
  static const Color primaryMuted  = Color(0x1AA8E8FF); // 10 %
  static const Color primarySubtle = Color(0x0DA8E8FF); //  5 %

  // ── Accent ────────────────────────────────────────────────
  // Re-use primary for active energy flow

  static const Color accent       = Color(0xFFA8E8FF);
  static const Color accentHover  = Color(0xFF3CD7FF);
  static const Color accentMuted  = Color(0x1AA8E8FF); // 10 %
  static const Color accentSubtle = Color(0x0DA8E8FF); //  5 %

  // ── Semantic ─────────────────────────────────────────────────────────────

  static const Color success      = Color(0xFF22C55E); // green-500
  static const Color successMuted = Color(0x1A22C55E);
  static const Color warning      = Color(0xFFEAB308); // yellow-500
  static const Color warningMuted = Color(0x1AEAB308);
  static const Color danger       = Color(0xFFEF4444); // red-500
  static const Color dangerMuted  = Color(0x1AEF4444);
  static const Color info         = Color(0xFF3B82F6); // blue-500
  static const Color infoMuted    = Color(0x1A3B82F6);

  // ── Flow States ──────────────────────────────────────────────────────────
  // The five canonical states of electricity flow through a metered node.

  static const Color flowNormal          = Color(0xFF22C55E);
  static const Color flowHighConsumption = Color(0xFFA8E8FF);
  static const Color flowSuspicious      = Color(0xFFEAB308);
  static const Color flowTheft           = Color(0xFFEF4444);
  static const Color flowOffline         = Color(0xFF52525B);

  // ── Risk Tiers ───────────────────────────────────────────────────────────
  // Four-band severity scale for anomaly scoring, house risk badges

  static const Color riskLow      = Color(0xFF22C55E);
  static const Color riskMedium   = Color(0xFFEAB308);
  static const Color riskHigh     = Color(0xFFF97316); // orange-500
  static const Color riskCritical = Color(0xFFEF4444);

  // ── Glow Colors ──────────────────────────────────────────────────────────

  static const Color glowPrimary = Color(0x40A8E8FF);
  static const Color glowCyan    = Color(0x40A8E8FF);
  static const Color glowDanger  = Color(0x40EF4444);
  static const Color glowSuccess = Color(0x4022C55E);
  static const Color glowWarning = Color(0x40EAB308);

  // ── Chart Palette ────────────────────────────────────────────────────────
  
  static const List<Color> chartPalette = [
    Color(0xFFA8E8FF), // Cyan
    Color(0xFF818CF8), // indigo-400
    Color(0xFF2DD4BF), // teal-400
    Color(0xFFEAB308), // yellow-500
    Color(0xFFF97316), // orange-500
    Color(0xFFF472B6), // pink-400
  ];
}
