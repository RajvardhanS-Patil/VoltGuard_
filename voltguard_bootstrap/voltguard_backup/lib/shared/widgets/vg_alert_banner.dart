import 'package:flutter/material.dart';

import '../../core/theme/color_tokens.dart';
import '../../core/theme/motion.dart';
import '../../core/theme/radii.dart';
import '../../core/theme/spacing.dart';
import '../../core/theme/typography.dart';

// ─────────────────────────────────────────────────────────────────────────────
// VoltGuard Design System — Alert Design Language
//
// Four severity levels, each with a distinct visual treatment:
//
//   Level      │  Left accent  │  Background      │  Icon
//   ───────────┼───────────────┼──────────────────┼──────────────
//   Info       │  Blue bar     │  surface1        │  info_outline
//   Success    │  Green bar    │  surface1        │  check_circle
//   Warning    │  Amber bar    │  surface1        │  warning_amber
//   Critical   │  Red bar      │  danger at 8%    │  error + pulse
//
// Critical alerts additionally get a pulsing left-bar animation and a
// subtle red background tint to demand attention.
//
// Usage:
//   VGAlertBanner(
//     level: VGAlertLevel.critical,
//     title: 'Theft Detected',
//     message: 'Transformer T-14 / House H-207 — anomaly score 0.94',
//     action: VGAlertAction(label: 'Investigate', onPressed: () {}),
//   )
// ─────────────────────────────────────────────────────────────────────────────

enum VGAlertLevel { info, success, warning, critical }

class VGAlertAction {
  const VGAlertAction({required this.label, required this.onPressed});
  final String label;
  final VoidCallback onPressed;
}

class VGAlertBanner extends StatefulWidget {
  const VGAlertBanner({
    super.key,
    required this.level,
    required this.title,
    this.message,
    this.action,
    this.dismissible = true,
    this.onDismiss,
  });

  final VGAlertLevel level;
  final String title;
  final String? message;
  final VGAlertAction? action;
  final bool dismissible;
  final VoidCallback? onDismiss;

  @override
  State<VGAlertBanner> createState() => _VGAlertBannerState();
}

class _VGAlertBannerState extends State<VGAlertBanner>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pulseController;
  bool _dismissed = false;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: VGMotion.heartbeat,
    );

    if (widget.level == VGAlertLevel.critical) {
      _pulseController.repeat(reverse: true);
    }
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  Color get _accentColor {
    switch (widget.level) {
      case VGAlertLevel.info:
        return VGColors.info;
      case VGAlertLevel.success:
        return VGColors.success;
      case VGAlertLevel.warning:
        return VGColors.warning;
      case VGAlertLevel.critical:
        return VGColors.danger;
    }
  }

  IconData get _icon {
    switch (widget.level) {
      case VGAlertLevel.info:
        return Icons.info_outline_rounded;
      case VGAlertLevel.success:
        return Icons.check_circle_outline_rounded;
      case VGAlertLevel.warning:
        return Icons.warning_amber_rounded;
      case VGAlertLevel.critical:
        return Icons.error_outline_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_dismissed) return const SizedBox.shrink();

    return AnimatedContainer(
      duration: VGMotion.cardTransition.duration,
      curve: VGMotion.cardTransition.curve,
      decoration: BoxDecoration(
        color: widget.level == VGAlertLevel.critical
            ? VGColors.dangerMuted
            : VGColors.surface1,
        borderRadius: VGRadii.lgRadius,
        border: Border.all(
          color: _accentColor.withValues(alpha: 0.2),
          width: 1,
        ),
      ),
      child: IntrinsicHeight(
        child: Row(
          children: [
            // ── Left accent bar ──────────────────────────────────────
            _LeftAccentBar(
              color: _accentColor,
              animate: widget.level == VGAlertLevel.critical,
              controller: _pulseController,
            ),

            // ── Content ──────────────────────────────────────────────
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: VGSpacing.lg,
                  vertical: VGSpacing.md,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(_icon, size: 16, color: _accentColor),
                        const SizedBox(width: VGSpacing.sm),
                        Expanded(
                          child: Text(
                            widget.title,
                            style: VGTypography.titleMd.copyWith(
                              color: VGColors.textPrimary,
                            ),
                          ),
                        ),
                        if (widget.dismissible)
                          GestureDetector(
                            onTap: () {
                              setState(() => _dismissed = true);
                              widget.onDismiss?.call();
                            },
                            child: Icon(
                              Icons.close_rounded,
                              size: 16,
                              color: VGColors.textTertiary,
                            ),
                          ),
                      ],
                    ),
                    if (widget.message != null) ...[
                      const SizedBox(height: VGSpacing.xs),
                      Text(
                        widget.message!,
                        style: VGTypography.bodyMd.copyWith(
                          color: VGColors.textSecondary,
                        ),
                      ),
                    ],
                    if (widget.action != null) ...[
                      const SizedBox(height: VGSpacing.md),
                      GestureDetector(
                        onTap: widget.action!.onPressed,
                        child: Text(
                          widget.action!.label,
                          style: VGTypography.bodyMd.copyWith(
                            color: _accentColor,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Left accent bar with optional pulse animation ───────────────────────────

class _LeftAccentBar extends StatelessWidget {
  const _LeftAccentBar({
    required this.color,
    required this.animate,
    required this.controller,
  });

  final Color color;
  final bool animate;
  final AnimationController controller;

  @override
  Widget build(BuildContext context) {
    if (!animate) {
      return Container(
        width: 4,
        decoration: BoxDecoration(
          color: color,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(12),
            bottomLeft: Radius.circular(12),
          ),
        ),
      );
    }

    return AnimatedBuilder(
      animation: controller,
      builder: (context, child) {
        final opacity = Tween<double>(begin: 0.4, end: 1.0)
            .animate(CurvedAnimation(parent: controller, curve: VGMotion.pulse))
            .value;

        return Container(
          width: 4,
          decoration: BoxDecoration(
            color: color.withValues(alpha: opacity),
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(12),
              bottomLeft: Radius.circular(12),
            ),
            boxShadow: [
              BoxShadow(
                color: color.withValues(alpha: opacity * 0.4),
                blurRadius: 8,
                spreadRadius: 0,
              ),
            ],
          ),
        );
      },
    );
  }
}

// ── Inline Alert (for form validation, field-level messages) ─────────────────

class VGInlineAlert extends StatelessWidget {
  const VGInlineAlert({
    super.key,
    required this.message,
    this.level = VGAlertLevel.info,
  });

  final String message;
  final VGAlertLevel level;

  @override
  Widget build(BuildContext context) {
    final color = _colorForLevel(level);
    return Row(
      children: [
        Icon(_iconForLevel(level), size: 14, color: color),
        const SizedBox(width: VGSpacing.xs),
        Expanded(
          child: Text(
            message,
            style: VGTypography.caption.copyWith(color: color),
          ),
        ),
      ],
    );
  }

  Color _colorForLevel(VGAlertLevel l) {
    switch (l) {
      case VGAlertLevel.info:
        return VGColors.info;
      case VGAlertLevel.success:
        return VGColors.success;
      case VGAlertLevel.warning:
        return VGColors.warning;
      case VGAlertLevel.critical:
        return VGColors.danger;
    }
  }

  IconData _iconForLevel(VGAlertLevel l) {
    switch (l) {
      case VGAlertLevel.info:
        return Icons.info_outline_rounded;
      case VGAlertLevel.success:
        return Icons.check_circle_outline_rounded;
      case VGAlertLevel.warning:
        return Icons.warning_amber_rounded;
      case VGAlertLevel.critical:
        return Icons.error_outline_rounded;
    }
  }
}
