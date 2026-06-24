import 'package:flutter/material.dart';
import '../../core/theme/color_tokens.dart';
import '../../core/theme/spacing.dart';

// ─────────────────────────────────────────────────────────────────────────────
// VoltGuard Card
//
// A standardized container used throughout the desktop dashboard to ensure
// consistent border radii, elevation, internal padding, and hover states.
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
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: VGColors.borderStrong.withValues(alpha: 0.1),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.15),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onTap,
            hoverColor: VGColors.surfaceHover.withValues(alpha: 0.05),
            splashColor: VGColors.accent.withValues(alpha: 0.1),
            child: Padding(
              padding: padding,
              child: child,
            ),
          ),
        ),
      ),
    );

    // If no onTap is provided, we still use the card but disable the InkWell
    // effect by simply not providing onTap to the InkWell. 
    // The Material widget helps with text rendering consistency.
    return card;
  }
}
