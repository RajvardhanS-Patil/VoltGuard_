import 'package:flutter/material.dart';

import '../../core/theme/color_tokens.dart';
import '../../core/theme/electricity_flow_language.dart';
import '../../core/theme/motion.dart';

// ─────────────────────────────────────────────────────────────────────────────
// VoltGuard Design System — Status Indicators
//
// Live-status visual elements:
//   • Pulse Dot     — a breathing circle that signals "live data"
//   • Status Dot    — a static colored circle for list items / tables
//   • Live Beacon   — a larger pulsing ring for critical alerts
//
// These are the smallest atomic visual elements in the design system.
// They convey real-time system health at a glance — like LEDs on a
// control panel.
// ─────────────────────────────────────────────────────────────────────────────

/// A small colored dot with an optional breathing pulse animation.
/// Use in table rows, list items, or card headers to show live status.
class VGPulseDot extends StatefulWidget {
  const VGPulseDot({
    super.key,
    required this.color,
    this.size = 8.0,
    this.animate = true,
  });

  /// Convenience constructor from a flow state.
  factory VGPulseDot.fromFlowState(FlowState state, {double size = 8.0}) {
    final spec = ElectricityFlowLanguage.specFor(state);
    return VGPulseDot(
      color: spec.color,
      size: size,
      animate: state != FlowState.offline,
    );
  }

  final Color color;
  final double size;

  /// Whether to show the breathing pulse animation.
  final bool animate;

  @override
  State<VGPulseDot> createState() => _VGPulseDotState();
}

class _VGPulseDotState extends State<VGPulseDot>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _scaleAnimation;
  late final Animation<double> _opacityAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: VGMotion.breathe,
    );

    _scaleAnimation = Tween<double>(begin: 1.0, end: 1.6).animate(
      CurvedAnimation(parent: _controller, curve: VGMotion.pulse),
    );

    _opacityAnimation = Tween<double>(begin: 0.6, end: 0.0).animate(
      CurvedAnimation(parent: _controller, curve: VGMotion.pulse),
    );

    if (widget.animate) {
      _controller.repeat();
    }
  }

  @override
  void didUpdateWidget(VGPulseDot oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.animate && !_controller.isAnimating) {
      _controller.repeat();
    } else if (!widget.animate && _controller.isAnimating) {
      _controller.stop();
      _controller.reset();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: widget.size * 2,
      height: widget.size * 2,
      child: Center(
        child: Stack(
          alignment: Alignment.center,
          children: [
            // Pulse ring (animated)
            if (widget.animate)
              AnimatedBuilder(
                animation: _controller,
                builder: (context, child) {
                  return Container(
                    width: widget.size * _scaleAnimation.value,
                    height: widget.size * _scaleAnimation.value,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: widget.color
                          .withValues(alpha: _opacityAnimation.value),
                    ),
                  );
                },
              ),

            // Core dot (static)
            Container(
              width: widget.size,
              height: widget.size,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: widget.color,
                boxShadow: widget.animate
                    ? [
                        BoxShadow(
                          color: widget.color.withValues(alpha: 0.4),
                          blurRadius: widget.size,
                        ),
                      ]
                    : null,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// A static status dot — no animation. For table cells and compact lists.
class VGStatusDot extends StatelessWidget {
  const VGStatusDot({
    super.key,
    required this.color,
    this.size = 6.0,
  });

  factory VGStatusDot.fromFlowState(FlowState state, {double size = 6.0}) {
    return VGStatusDot(
      color: ElectricityFlowLanguage.specFor(state).color,
      size: size,
    );
  }

  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: color,
      ),
    );
  }
}

/// A larger pulsing ring beacon for critical-level alerts. Used on the
/// dashboard to draw attention to active theft or critical anomalies.
class VGLiveBeacon extends StatefulWidget {
  const VGLiveBeacon({
    super.key,
    this.color = VGColors.danger,
    this.size = 24.0,
    this.icon,
  });

  final Color color;
  final double size;
  final IconData? icon;

  @override
  State<VGLiveBeacon> createState() => _VGLiveBeaconState();
}

class _VGLiveBeaconState extends State<VGLiveBeacon>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: VGMotion.heartbeat,
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final pulse = Tween<double>(begin: 1.0, end: 1.8)
            .animate(CurvedAnimation(parent: _controller, curve: VGMotion.pulse))
            .value;
        final opacity = Tween<double>(begin: 0.5, end: 0.0)
            .animate(CurvedAnimation(parent: _controller, curve: VGMotion.pulse))
            .value;

        return SizedBox(
          width: widget.size * 2,
          height: widget.size * 2,
          child: Center(
            child: Stack(
              alignment: Alignment.center,
              children: [
                // Outer pulse ring
                Container(
                  width: widget.size * pulse,
                  height: widget.size * pulse,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: widget.color.withValues(alpha: opacity),
                      width: 2,
                    ),
                  ),
                ),
                // Inner filled circle
                Container(
                  width: widget.size,
                  height: widget.size,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: widget.color.withValues(alpha: 0.2),
                    border: Border.all(color: widget.color, width: 2),
                  ),
                  child: widget.icon != null
                      ? Icon(
                          widget.icon,
                          size: widget.size * 0.5,
                          color: widget.color,
                        )
                      : null,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
