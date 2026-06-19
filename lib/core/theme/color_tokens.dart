import 'package:flutter/material.dart';

/// Raw color values only. Nothing here carries meaning by itself — the
/// *meaning* (flow-state, risk-tier) lives in [theme_extensions.dart] and is
/// the only thing feature code should ever reference.
class ColorTokens {
  ColorTokens._();

  // Brand seed — used to derive the base Material color scheme.
  static const Color brandSeed = Color(0xFF0B5FFF);

  // Flow-state palette (light mode)
  static const Color flowNormalLight = Color(0xFF2E9E5B);
  static const Color flowHighConsumptionLight = Color(0xFF1F7A43);
  static const Color flowSuspiciousLight = Color(0xFFE0A800);
  static const Color flowTheftLight = Color(0xFFD64545);
  static const Color flowOfflineLight = Color(0xFF9AA0A6);

  // Flow-state palette (dark mode) — re-tuned for contrast on dark canvas.
  static const Color flowNormalDark = Color(0xFF3DDC84);
  static const Color flowHighConsumptionDark = Color(0xFF2BAE66);
  static const Color flowSuspiciousDark = Color(0xFFF2C14E);
  static const Color flowTheftDark = Color(0xFFFF6B6B);
  static const Color flowOfflineDark = Color(0xFF6E7378);

  // Risk-tier palette (shared light/dark — bands are intentionally muted)
  static const Color riskLow = Color(0xFF2E9E5B);
  static const Color riskMedium = Color(0xFFE0A800);
  static const Color riskHigh = Color(0xFFE07B39);
  static const Color riskCritical = Color(0xFFD64545);

  // Neutral surface tones
  static const Color surfaceLight = Color(0xFFF7F8FA);
  static const Color surfaceDark = Color(0xFF14161A);
}
