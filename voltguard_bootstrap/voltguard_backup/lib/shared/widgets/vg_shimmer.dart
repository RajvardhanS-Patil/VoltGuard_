import 'package:flutter/material.dart';

import '../../core/theme/color_tokens.dart';
import '../../core/theme/motion.dart';
import '../../core/theme/radii.dart';

// ─────────────────────────────────────────────────────────────────────────────
// VoltGuard Design System — Shimmer / Skeleton Loading
//
// Pulse-shimmer loading placeholders for content that hasn't arrived yet.
// Used in every feature screen's loading state instead of spinners.
//
// The shimmer sweep is a horizontal gradient that slides across the
// placeholder shape, mimicking the Linear / Apple loading pattern:
//   surface1 → surface2 → surface1 (repeating left-to-right).
//
// Components:
//   VGShimmer       — wraps any child with a shimmer overlay
//   VGShimmerBlock   — rectangular shimmer placeholder
//   VGShimmerCircle  — circular shimmer placeholder
//   VGShimmerLine    — text-line–height shimmer placeholder
// ─────────────────────────────────────────────────────────────────────────────

class VGShimmer extends StatefulWidget {
  const VGShimmer({
    super.key,
    required this.child,
    this.enabled = true,
  });

  final Widget child;
  final bool enabled;

  @override
  State<VGShimmer> createState() => _VGShimmerState();
}

class _VGShimmerState extends State<VGShimmer>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: VGMotion.shimmer,
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!widget.enabled) return widget.child;

    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return ShaderMask(
          shaderCallback: (bounds) {
            final dx = _controller.value * 2 - 0.5;
            return LinearGradient(
              begin: Alignment(-1.0 + dx * 2, 0),
              end: Alignment(0.0 + dx * 2, 0),
              colors: const [
                VGColors.surface1,
                VGColors.surface2,
                VGColors.surface1,
              ],
              stops: const [0.0, 0.5, 1.0],
            ).createShader(bounds);
          },
          blendMode: BlendMode.srcATop,
          child: widget.child,
        );
      },
    );
  }
}

/// Rectangular shimmer placeholder.
class VGShimmerBlock extends StatelessWidget {
  const VGShimmerBlock({
    super.key,
    this.width,
    this.height = 120,
    this.borderRadius,
  });

  final double? width;
  final double height;
  final BorderRadius? borderRadius;

  @override
  Widget build(BuildContext context) {
    return VGShimmer(
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: VGColors.surface1,
          borderRadius: borderRadius ?? VGRadii.card,
        ),
      ),
    );
  }
}

/// Circular shimmer placeholder (avatars, icons).
class VGShimmerCircle extends StatelessWidget {
  const VGShimmerCircle({super.key, this.size = 40});

  final double size;

  @override
  Widget build(BuildContext context) {
    return VGShimmer(
      child: Container(
        width: size,
        height: size,
        decoration: const BoxDecoration(
          color: VGColors.surface1,
          shape: BoxShape.circle,
        ),
      ),
    );
  }
}

/// Text-line shimmer placeholder. Use multiple of these in a Column
/// to simulate loading body text.
class VGShimmerLine extends StatelessWidget {
  const VGShimmerLine({
    super.key,
    this.width,
    this.height = 12,
  });

  /// Width as a fraction of parent (0.0 – 1.0) or null for full width.
  final double? width;
  final double height;

  @override
  Widget build(BuildContext context) {
    return VGShimmer(
      child: FractionallySizedBox(
        widthFactor: width,
        child: Container(
          height: height,
          decoration: BoxDecoration(
            color: VGColors.surface1,
            borderRadius: VGRadii.xsRadius,
          ),
        ),
      ),
    );
  }
}

/// A pre-composed skeleton for a metric card loading state.
class VGMetricTileSkeleton extends StatelessWidget {
  const VGMetricTileSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: VGColors.surface1,
        borderRadius: VGRadii.card,
        border: Border.all(color: VGColors.borderSubtle),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          VGShimmerLine(width: 0.5, height: 10),
          SizedBox(height: 16),
          VGShimmerLine(width: 0.7, height: 28),
          SizedBox(height: 8),
          VGShimmerLine(width: 0.3, height: 10),
        ],
      ),
    );
  }
}
