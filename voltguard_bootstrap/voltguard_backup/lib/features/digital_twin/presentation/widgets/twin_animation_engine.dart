import 'dart:math' as math;
import 'package:flutter/material.dart';

import '../../../../core/theme/motion.dart';

// ─────────────────────────────────────────────────────────────────────────────
// Digital Twin — Animation Engine
//
// A dedicated controller for the continuous animations in the Digital Twin:
//   1. Dash Offset: Moves the dashed lines to simulate power flow.
//   2. Pulse: A 0.0 -> 1.0 -> 0.0 breathing cycle for glow halos.
//   3. Strobe: A rapid flashing cycle for critical (theft) states.
//
// This is decoupled from the UI so it can be passed into the CustomPainter,
// which repaints every frame while this controller runs.
// ─────────────────────────────────────────────────────────────────────────────

class TwinAnimationEngine extends ChangeNotifier {
  TwinAnimationEngine(this.vsync) {
    _initControllers();
  }

  final TickerProvider vsync;

  late final AnimationController _dashController;
  late final AnimationController _pulseController;
  late final AnimationController _strobeController;

  /// Current offset for animating dashed lines.
  double get dashOffset => _dashController.value * 100.0; // Arbitrary distance multiplier

  /// Current pulse phase (0.0 to 1.0 to 0.0), used for breathing glows.
  double get pulsePhase => math.sin(_pulseController.value * math.pi * 2).abs();

  /// Current strobe phase (0.0 or 1.0 sharp toggle), used for theft flashing.
  double get strobePhase => _strobeController.value < 0.5 ? 1.0 : 0.0;

  void _initControllers() {
    // Dash animation (continuous linear flow)
    _dashController = AnimationController(
      vsync: vsync,
      duration: VGMotion.flowCycle,
    )..repeat();

    // Pulse animation (smooth heartbeat)
    _pulseController = AnimationController(
      vsync: vsync,
      duration: VGMotion.heartbeat,
    )..repeat();

    // Strobe animation (rapid, aggressive flash for theft)
    _strobeController = AnimationController(
      vsync: vsync,
      duration: const Duration(milliseconds: 300),
    )..repeat();

    // Notify listeners (the CustomPainter) on every frame of the dash controller,
    // since it's the fastest/smoothest continuous value.
    _dashController.addListener(notifyListeners);
  }

  @override
  void dispose() {
    _dashController.dispose();
    _pulseController.dispose();
    _strobeController.dispose();
    super.dispose();
  }
}
