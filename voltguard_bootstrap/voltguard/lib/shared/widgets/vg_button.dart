import 'package:flutter/material.dart';

import '../../core/theme/color_tokens.dart';
import '../../core/theme/gradients.dart';
import '../../core/theme/motion.dart';
import '../../core/theme/radii.dart';
import '../../core/theme/typography.dart';

// ─────────────────────────────────────────────────────────────────────────────
// VoltGuard Design System — Button System
//
// Three visual tiers × two sizes = six button variants.
//
//   Tier       │  Use case
//   ───────────┼───────────────────────────────────────────────
//   Primary    │  Main CTA — solid fill, high contrast
//   Secondary  │  Supporting action — outline, medium emphasis
//   Ghost      │  Tertiary action — text only, low emphasis
//
//   Size       │  Context
//   ───────────┼───────────────────────────────────────────────
//   Default    │  Standard button in forms, dialogs, cards
//   Compact    │  Table row actions, inline controls, badges
//
// All buttons include:
//   • Smooth hover glow (productive curve, fast duration)
//   • Scale-down on press (0.97, micro duration)
//   • Optional leading icon
//   • Disabled state with muted colors
// ─────────────────────────────────────────────────────────────────────────────

enum VGButtonTier { primary, secondary, ghost }
enum VGButtonSize { defaultSize, compact }

class VGButton extends StatefulWidget {
  const VGButton({
    super.key,
    required this.label,
    this.onPressed,
    this.icon,
    this.tier = VGButtonTier.primary,
    this.size = VGButtonSize.defaultSize,
    this.loading = false,
    this.danger = false,
    this.expanded = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final VGButtonTier tier;
  final VGButtonSize size;
  final bool loading;

  /// When true, uses danger colors instead of primary.
  final bool danger;

  /// When true, stretches to fill available width.
  final bool expanded;

  @override
  State<VGButton> createState() => _VGButtonState();
}

class _VGButtonState extends State<VGButton> {
  bool _hovered = false;
  bool _pressed = false;

  bool get _enabled => widget.onPressed != null && !widget.loading;
  Color get _accentColor =>
      widget.danger ? VGColors.danger : VGColors.primary;
  Color get _accentHover =>
      widget.danger ? const Color(0xFFDC2626) : VGColors.primaryHover;

  @override
  Widget build(BuildContext context) {
    final isCompact = widget.size == VGButtonSize.compact;
    final vertPad = isCompact ? 6.0 : 12.0;
    final horizPad = isCompact ? 12.0 : 20.0;
    final fontSize = isCompact ? VGTypography.caption : VGTypography.bodyLg;
    final iconSize = isCompact ? 14.0 : 18.0;

    return MouseRegion(
      onEnter: _enabled ? (_) => setState(() => _hovered = true) : null,
      onExit: _enabled ? (_) => setState(() => _hovered = false) : null,
      cursor: _enabled ? SystemMouseCursors.click : SystemMouseCursors.basic,
      child: GestureDetector(
        onTap: _enabled ? widget.onPressed : null,
        onTapDown: _enabled ? (_) => setState(() => _pressed = true) : null,
        onTapUp: _enabled ? (_) => setState(() => _pressed = false) : null,
        onTapCancel: _enabled ? () => setState(() => _pressed = false) : null,
        child: AnimatedContainer(
          duration: VGMotion.buttonPress.duration,
          curve: VGMotion.buttonPress.curve,
          transform: _pressed
              ? (Matrix4.identity()..scale(0.97, 0.97))
              : Matrix4.identity(),
          transformAlignment: Alignment.center,
          child: AnimatedContainer(
            duration: VGMotion.hoverFade.duration,
            curve: VGMotion.hoverFade.curve,
            padding: EdgeInsets.symmetric(
              horizontal: horizPad,
              vertical: vertPad,
            ),
            constraints: widget.expanded
                ? const BoxConstraints(minWidth: double.infinity)
                : null,
            decoration: _decoration(),
            child: Row(
              mainAxisSize:
                  widget.expanded ? MainAxisSize.max : MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (widget.loading) ...[
                  SizedBox(
                    width: iconSize,
                    height: iconSize,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: _foregroundColor(),
                    ),
                  ),
                  const SizedBox(width: 8),
                ] else if (widget.icon != null) ...[
                  Icon(widget.icon, size: iconSize, color: _foregroundColor()),
                  const SizedBox(width: 8),
                ],
                Text(
                  widget.label,
                  style: fontSize.copyWith(
                    fontWeight: FontWeight.w600,
                    color: _foregroundColor(),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  BoxDecoration _decoration() {
    switch (widget.tier) {
      case VGButtonTier.primary:
        if (!_enabled) {
          return BoxDecoration(
            color: VGColors.surface2,
            borderRadius: VGRadii.button,
          );
        }
        return BoxDecoration(
          color: _hovered ? _accentHover : _accentColor,
          borderRadius: VGRadii.button,
          boxShadow: _hovered
              ? [
                  BoxShadow(
                    color: _accentColor.withValues(alpha: 0.3),
                    blurRadius: 16,
                  ),
                ]
              : null,
        );

      case VGButtonTier.secondary:
        return BoxDecoration(
          color: _hovered
              ? _accentColor.withValues(alpha: 0.08)
              : Colors.transparent,
          borderRadius: VGRadii.button,
          border: Border.all(
            color: _enabled ? VGColors.borderDefault : VGColors.borderSubtle,
            width: 1,
          ),
        );

      case VGButtonTier.ghost:
        return BoxDecoration(
          color: _hovered
              ? VGColors.surfaceHover
              : Colors.transparent,
          borderRadius: VGRadii.button,
        );
    }
  }

  Color _foregroundColor() {
    if (!_enabled) return VGColors.textDisabled;

    switch (widget.tier) {
      case VGButtonTier.primary:
        return widget.danger ? VGColors.textPrimary : VGColors.textInverse;
      case VGButtonTier.secondary:
        return _accentColor;
      case VGButtonTier.ghost:
        return _hovered ? VGColors.textPrimary : VGColors.textSecondary;
    }
  }
}

// ── Icon-Only Button ──────────────────────────────────────────────────────────

class VGIconButton extends StatefulWidget {
  const VGIconButton({
    super.key,
    required this.icon,
    this.onPressed,
    this.size = 36.0,
    this.iconSize = 18.0,
    this.tooltip,
  });

  final IconData icon;
  final VoidCallback? onPressed;
  final double size;
  final double iconSize;
  final String? tooltip;

  @override
  State<VGIconButton> createState() => _VGIconButtonState();
}

class _VGIconButtonState extends State<VGIconButton> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final child = MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      cursor: widget.onPressed != null
          ? SystemMouseCursors.click
          : MouseCursor.defer,
      child: GestureDetector(
        onTap: widget.onPressed,
        child: AnimatedContainer(
          duration: VGMotion.fast,
          curve: VGMotion.productive,
          width: widget.size,
          height: widget.size,
          decoration: BoxDecoration(
            color: _hovered ? VGColors.surfaceHover : Colors.transparent,
            borderRadius: VGRadii.mdRadius,
          ),
          alignment: Alignment.center,
          child: Icon(
            widget.icon,
            size: widget.iconSize,
            color: _hovered ? VGColors.textPrimary : VGColors.textTertiary,
          ),
        ),
      ),
    );

    if (widget.tooltip != null) {
      return Tooltip(message: widget.tooltip!, child: child);
    }
    return child;
  }
}
