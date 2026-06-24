import 'package:flutter/animation.dart';

// ─────────────────────────────────────────────────────────────────────────────
// VoltGuard Design System — Motion Design Rules
//
// Three animation personalities:
//
//   1. Productive  — snappy, invisible, gets out of the way.
//                    Button presses, toggles, hover feedback.
//   2. Expressive  — smooth and deliberate, guides attention.
//                    Screen transitions, card expand/collapse, modal entry.
//   3. Energetic   — alive and rhythmic, conveys real-time data.
//                    Flow pulses, glow breathe, anomaly heartbeat.
//
// Every animation in the app MUST use a named duration + named curve from
// this file. Ad-hoc `Duration(milliseconds: 300)` literals are banned.
// ─────────────────────────────────────────────────────────────────────────────

class VGMotion {
  VGMotion._();

  // ── Duration Scale ───────────────────────────────────────────────────────

  /// Instant feedback — button press, icon swap, color toggle.
  static const Duration micro  = Duration(milliseconds: 100);

  /// Fast response — ripple, focus ring, hover highlight.
  static const Duration fast   = Duration(milliseconds: 150);

  /// Standard transition — card flip, tab switch, fade.
  static const Duration normal = Duration(milliseconds: 250);

  /// Deliberate movement — slide-in panel, expand/collapse, modal.
  static const Duration slow   = Duration(milliseconds: 400);

  /// Grand entrance — page transition, onboarding reveal.
  static const Duration slower = Duration(milliseconds: 600);

  /// Cinematic — splash sequence, first-load hero animation.
  static const Duration scenic = Duration(milliseconds: 900);

  // ── Rhythm Durations (for repeating / looping animations) ────────────────

  /// Single pulse cycle for a "live" glow breathe effect.
  static const Duration breathe    = Duration(milliseconds: 2000);

  /// Heartbeat cycle for critical anomaly indicators.
  static const Duration heartbeat  = Duration(milliseconds: 1200);

  /// Flow-line dash animation cycle (electricity visual language).
  static const Duration flowCycle  = Duration(milliseconds: 1600);

  /// Shimmer sweep duration for loading skeletons.
  static const Duration shimmer    = Duration(milliseconds: 1500);

  // ── Curves ───────────────────────────────────────────────────────────────

  /// Default for productive animations. Fast start, gentle stop.
  static const Curve productive    = Curves.easeOutCubic;

  /// Symmetric ease for reversible motions (expand ↔ collapse).
  static const Curve expressive    = Cubic(0.4, 0.0, 0.2, 1.0);

  /// Slight overshoot — playful but controlled. Toggles, checkmarks.
  static const Curve spring        = Cubic(0.175, 0.885, 0.32, 1.275);

  /// Aggressive deceleration — elements snapping into place.
  static const Curve snap          = Cubic(0.0, 0.0, 0.2, 1.0);

  /// Linear — only for progress indicators and repeating animations.
  static const Curve steady        = Curves.linear;

  /// Soft sinusoidal — for breathe / pulse loops.
  static const Curve pulse         = Curves.easeInOut;

  // ── Semantic Presets ─────────────────────────────────────────────────────
  // Combine duration + curve for common patterns.

  /// Button feedback.
  static const MotionPreset buttonPress = MotionPreset(micro, productive);

  /// Hover/focus highlight.
  static const MotionPreset hoverFade = MotionPreset(fast, productive);

  /// Card enter/exit.
  static const MotionPreset cardTransition = MotionPreset(normal, expressive);

  /// Modal/sheet slide.
  static const MotionPreset sheetSlide = MotionPreset(slow, expressive);

  /// Page-level route transition.
  static const MotionPreset pageTransition = MotionPreset(slower, expressive);

  /// Live-data glow breathe.
  static const MotionPreset glowBreathe = MotionPreset(breathe, pulse);

  /// Critical anomaly pulse.
  static const MotionPreset anomalyPulse = MotionPreset(heartbeat, pulse);

  // ── Stagger Helpers ──────────────────────────────────────────────────────
  // For cascading list / grid animations.

  /// Delay between successive list items entering.
  static const Duration staggerInterval = Duration(milliseconds: 50);

  /// Maximum total stagger window (caps the cascade so it doesn't drag).
  static const Duration staggerMax = Duration(milliseconds: 400);

  /// Calculate stagger delay for item at [index], capped at [staggerMax].
  static Duration staggerDelay(int index) {
    final delay = Duration(
      milliseconds: staggerInterval.inMilliseconds * index,
    );
    return delay > staggerMax ? staggerMax : delay;
  }
}

/// Named pairing of duration + curve for a specific animation intent.
class MotionPreset {
  const MotionPreset(this.duration, this.curve);

  final Duration duration;
  final Curve curve;
}
