import 'package:flutter/material.dart';

// ─────────────────────────────────────────────────────────────────────────────
// VoltGuard Design System — Border Radii
//
// Philosophy: tighter radii than consumer apps. A command-center UI should
// feel precise and engineered — rounded enough to be modern, sharp enough
// to be serious. Think Linear, not Instagram.
// ─────────────────────────────────────────────────────────────────────────────

class VGRadii {
  VGRadii._();

  // ── Raw Values ───────────────────────────────────────────────────────────

  static const double none = 0.0;
  static const double xs   = 4.0;
  static const double sm   = 6.0;
  static const double md   = 8.0;
  static const double lg   = 12.0;
  static const double xl   = 16.0;
  static const double xxl  = 20.0;
  static const double full = 999.0;

  // ── Pre-built BorderRadius ───────────────────────────────────────────────
  // Avoids repeated `BorderRadius.circular(...)` allocations in build().

  static final BorderRadius noneRadius = BorderRadius.circular(none);
  static final BorderRadius xsRadius   = BorderRadius.circular(xs);
  static final BorderRadius smRadius   = BorderRadius.circular(sm);
  static final BorderRadius mdRadius   = BorderRadius.circular(md);
  static final BorderRadius lgRadius   = BorderRadius.circular(lg);
  static final BorderRadius xlRadius   = BorderRadius.circular(xl);
  static final BorderRadius xxlRadius  = BorderRadius.circular(xxl);
  static final BorderRadius fullRadius = BorderRadius.circular(full);

  // ── Semantic Aliases ─────────────────────────────────────────────────────

  /// Default card border radius (strict 4px).
  static final BorderRadius card = xsRadius;

  /// Button border radius (strict 4px).
  static final BorderRadius button = xsRadius;

  /// Badge / chip border radius (strict 4px, no pill shapes).
  static final BorderRadius badge = xsRadius;

  /// Input field border radius (strict 4px).
  static final BorderRadius input = xsRadius;

  /// Modal / bottom-sheet top corners.
  static const BorderRadius sheet = BorderRadius.only(
    topLeft: Radius.circular(4.0),
    topRight: Radius.circular(4.0),
  );
}
