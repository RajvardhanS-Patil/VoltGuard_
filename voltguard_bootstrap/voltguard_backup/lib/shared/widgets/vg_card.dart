import 'package:flutter/material.dart';

import '../../core/theme/color_tokens.dart';
import '../../core/theme/gradients.dart';
import '../../core/theme/motion.dart';
import '../../core/theme/radii.dart';
import '../../core/theme/shadows.dart';
import '../../core/theme/spacing.dart';

// ─────────────────────────────────────────────────────────────────────────────
// VoltGuard Design System — Card Hierarchy
//
// Four elevation tiers + a glass variant. Feature screens compose dashboards
// by choosing the right tier for each content block:
//
//   Level 0 (flat)      → Background panels, table containers, list groups
//   Level 1 (raised)    → Standard content cards, KPI tiles, list items
//   Level 2 (prominent) → Featured content, active-state cards, charts
//   Level 3 (hero)      → Primary CTA card, critical alerts, hero metrics
//   Glass               → Overlay panels, floating toolbars, picture-in-picture
// ─────────────────────────────────────────────────────────────────────────────

/// Elevation tier for [VGCard].
enum VGCardLevel { flat, raised, prominent, hero, glass }

/// The core card component. Every card in VoltGuard should be a [VGCard]
/// with an explicit [level] — never a raw `Container` or `Material`.
class VGCard extends StatefulWidget {
  const VGCard({
    super.key,
    required this.child,
    this.level = VGCardLevel.raised,
    this.onTap,
    this.onLongPress,
    this.padding,
    this.glowColor,
    this.borderColor,
    this.width,
    this.height,
  });

  final Widget child;
  final VGCardLevel level;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;

  /// Override default padding. Defaults to [VGSpacing.cardPadding].
  final EdgeInsetsGeometry? padding;

  /// Optional custom glow color. Only used on [VGCardLevel.prominent] and
  /// [VGCardLevel.hero]. If null, uses the level's default glow.
  final Color? glowColor;

  /// Optional border color override.
  final Color? borderColor;

  final double? width;
  final double? height;

  @override
  State<VGCard> createState() => _VGCardState();
}

class _VGCardState extends State<VGCard> {
  bool _hovered = false;
  bool _pressed = false;

  bool get _interactive => widget.onTap != null || widget.onLongPress != null;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: _interactive ? (_) => setState(() => _hovered = true) : null,
      onExit: _interactive ? (_) => setState(() => _hovered = false) : null,
      cursor: _interactive ? SystemMouseCursors.click : MouseCursor.defer,
      child: GestureDetector(
        onTap: widget.onTap,
        onLongPress: widget.onLongPress,
        onTapDown: _interactive ? (_) => setState(() => _pressed = true) : null,
        onTapUp: _interactive ? (_) => setState(() => _pressed = false) : null,
        onTapCancel: _interactive ? () => setState(() => _pressed = false) : null,
        child: AnimatedContainer(
          duration: VGMotion.hoverFade.duration,
          curve: VGMotion.hoverFade.curve,
          width: widget.width,
          height: widget.height,
          transform: _pressed
              ? (Matrix4.identity()..scale(0.98, 0.98))
              : Matrix4.identity(),
          transformAlignment: Alignment.center,
          decoration: _decoration(),
          child: Padding(
            padding: widget.padding ??
                const EdgeInsets.all(VGSpacing.cardPadding),
            child: widget.child,
          ),
        ),
      ),
    );
  }

  BoxDecoration _decoration() {
    switch (widget.level) {
      case VGCardLevel.flat:
        return BoxDecoration(
          color: _hovered ? VGColors.surfaceHover : VGColors.surface1,
          borderRadius: VGRadii.card,
          border: Border.all(
            color: widget.borderColor ?? VGColors.borderSubtle,
            width: 1,
          ),
        );

      case VGCardLevel.raised:
        return BoxDecoration(
          color: _hovered ? VGColors.surfaceHover : VGColors.surface1,
          borderRadius: VGRadii.card,
          border: Border.all(
            color: widget.borderColor ?? VGColors.borderDefault,
            width: 1,
          ),
          boxShadow: VGShadows.sm,
        );

      case VGCardLevel.prominent:
        return BoxDecoration(
          color: _hovered ? VGColors.surfaceHover : VGColors.surface2,
          borderRadius: VGRadii.card,
          border: Border.all(
            color: widget.borderColor ?? VGColors.borderStrong,
            width: 1,
          ),
          boxShadow: _hovered
              ? VGShadows.glowMedium(widget.glowColor ?? VGColors.primary)
              : VGShadows.glowSoft(widget.glowColor ?? VGColors.primary),
        );

      case VGCardLevel.hero:
        return BoxDecoration(
          borderRadius: VGRadii.card,
          gradient: VGGradients.brand,
          boxShadow: _hovered ? VGShadows.heroCard : VGShadows.lg,
        );

      case VGCardLevel.glass:
        return BoxDecoration(
          color: VGColors.surface1.withValues(alpha: 0.6),
          borderRadius: VGRadii.card,
          border: Border.all(
            color: widget.borderColor ?? VGColors.borderSubtle,
            width: 1,
          ),
        );
    }
  }
}

// ── Gradient Border Card ─────────────────────────────────────────────────────
// For prominent cards that need a shimmering multi-color border edge.
// Usage:
//   VGGradientBorderCard(
//     gradient: VGGradients.accentBorder,
//     child: YourContent(),
//   )

class VGGradientBorderCard extends StatelessWidget {
  const VGGradientBorderCard({
    super.key,
    required this.child,
    this.gradient = VGGradients.accentBorder,
    this.borderWidth = 1.5,
    this.padding,
  });

  final Widget child;
  final Gradient gradient;
  final double borderWidth;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: VGRadii.card,
        gradient: gradient,
      ),
      padding: EdgeInsets.all(borderWidth),
      child: Container(
        decoration: BoxDecoration(
          color: VGColors.surface1,
          borderRadius: BorderRadius.circular(VGRadii.lg - borderWidth),
        ),
        padding:
            padding ?? const EdgeInsets.all(VGSpacing.cardPadding),
        child: child,
      ),
    );
  }
}
