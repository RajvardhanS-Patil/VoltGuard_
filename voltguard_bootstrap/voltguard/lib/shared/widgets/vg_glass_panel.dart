import 'dart:ui';

import 'package:flutter/material.dart';

import '../../core/theme/color_tokens.dart';
import '../../core/theme/motion.dart';
import '../../core/theme/radii.dart';
import '../../core/theme/spacing.dart';

// ─────────────────────────────────────────────────────────────────────────────
// VoltGuard Design System — Glass Panel
//
// Frosted-glass overlay panels for floating toolbars, mini-players, and
// picture-in-picture overlays on the Digital Twin canvas. Uses
// BackdropFilter for the blur and a semi-transparent tinted surface.
//
// Inspired by Apple's vibrancy / Linear's command palette.
// ─────────────────────────────────────────────────────────────────────────────

class VGGlassPanel extends StatelessWidget {
  const VGGlassPanel({
    super.key,
    required this.child,
    this.blurRadius = 12.0,
    this.opacity = 0.6,
    this.borderRadius,
    this.padding,
    this.border = true,
  });

  final Widget child;

  /// Backdrop blur intensity.
  final double blurRadius;

  /// Surface tint opacity (0.0 = fully transparent, 1.0 = fully opaque).
  final double opacity;

  /// Custom border radius. Defaults to [VGRadii.card].
  final BorderRadius? borderRadius;

  /// Inner padding. Defaults to [VGSpacing.cardPadding].
  final EdgeInsetsGeometry? padding;

  /// Whether to show a subtle border.
  final bool border;

  @override
  Widget build(BuildContext context) {
    final radius = borderRadius ?? VGRadii.card;

    return ClipRRect(
      borderRadius: radius,
      child: BackdropFilter(
        filter: ImageFilter.blur(
          sigmaX: blurRadius,
          sigmaY: blurRadius,
        ),
        child: AnimatedContainer(
          duration: VGMotion.fast,
          decoration: BoxDecoration(
            color: VGColors.surface1.withValues(alpha: opacity),
            borderRadius: radius,
            border: border
                ? Border.all(color: VGColors.borderSubtle, width: 1)
                : null,
          ),
          padding: padding ?? const EdgeInsets.all(VGSpacing.cardPadding),
          child: child,
        ),
      ),
    );
  }
}
