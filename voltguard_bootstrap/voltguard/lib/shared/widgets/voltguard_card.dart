import 'package:flutter/material.dart';
import '../../core/theme/color_tokens.dart';
import '../../core/theme/radii.dart';
import '../../core/theme/spacing.dart';

// ─────────────────────────────────────────────────────────────────────────────
// VoltGuard Card
//
// A standardized container used throughout the desktop dashboard to ensure
// consistent border radii, elevation, internal padding, and hover states.
// Updated for Obsidian Utility System (flat, no shadows).
// ─────────────────────────────────────────────────────────────────────────────

class VoltGuardCard extends StatelessWidget {
  const VoltGuardCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(VGSpacing.xl), // 24px default
    this.onTap,
    this.backgroundColor = VGColors.surface1,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final VoidCallback? onTap;
  final Color backgroundColor;

  @override
  Widget build(BuildContext context) {
    Widget card = Container(
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: VGRadii.card,
        border: Border.all(
          color: VGColors.borderDefault,
          width: 1,
        ),
      ),
      child: ClipRRect(
        borderRadius: VGRadii.card,
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onTap,
            hoverColor: VGColors.surfaceHover,
            splashColor: VGColors.primaryMuted,
            child: Padding(
              padding: padding,
              child: child,
            ),
          ),
        ),
      ),
    );

    return card;
  }
}
