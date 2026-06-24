import 'package:flutter/material.dart';

import '../../core/theme/color_tokens.dart';
import '../../core/theme/motion.dart';
import '../../core/theme/radii.dart';
import '../../core/theme/spacing.dart';
import '../../core/theme/typography.dart';

// ─────────────────────────────────────────────────────────────────────────────
// VoltGuard Design System — Metric Tile
//
// The primary KPI display component. Used in the dashboard's top row
// to show colony-level metrics: total kWh, active anomalies, theft
// recoveries, grid health score, etc.
//
// Anatomy:
//   ┌───────────────────────────────────────┐
//   │  ● Label                       [icon] │
//   │                                       │
//   │  1,247.3 kWh         ▲ 12.4 %        │
//   │  ~~~~~~~~ value       ~~~~~~~~ delta  │
//   │                                       │
//   │  ▂▃▅▆▇▅▃▂ (optional sparkline)       │
//   └───────────────────────────────────────┘
//
// The metric tile uses monospace typography for values so numbers
// don't jump around when digits change (tabular figures).
// ─────────────────────────────────────────────────────────────────────────────

class VGMetricTile extends StatelessWidget {
  const VGMetricTile({
    super.key,
    required this.label,
    required this.value,
    this.unit,
    this.delta,
    this.deltaPositive,
    this.icon,
    this.iconColor,
    this.sparklineWidget,
    this.onTap,
  });

  /// The metric label (e.g. "Total Consumption").
  final String label;

  /// The formatted metric value (e.g. "1,247.3").
  final String value;

  /// Optional unit suffix (e.g. "kWh", "%").
  final String? unit;

  /// Optional delta string (e.g. "+12.4%", "-3 incidents").
  final String? delta;

  /// Whether the delta is positive (green) or negative (red).
  /// Null = neutral (secondary color).
  final bool? deltaPositive;

  /// Leading icon for context.
  final IconData? icon;

  /// Icon color. Defaults to [VGColors.primary].
  final Color? iconColor;

  /// Optional sparkline widget rendered at the bottom.
  final Widget? sparklineWidget;

  /// Tap handler — navigates to the detail view for this metric.
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: onTap != null ? SystemMouseCursors.click : MouseCursor.defer,
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: VGMotion.hoverFade.duration,
          padding: const EdgeInsets.all(VGSpacing.cardPadding),
          decoration: BoxDecoration(
            color: VGColors.surface1,
            borderRadius: VGRadii.card,
            border: Border.all(color: VGColors.borderSubtle, width: 1),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              // ── Header row: label + icon ──────────────────────────────
              Row(
                children: [
                  if (icon != null) ...[
                    Container(
                      width: 28,
                      height: 28,
                      decoration: BoxDecoration(
                        color: (iconColor ?? VGColors.primary)
                            .withValues(alpha: 0.12),
                        borderRadius: VGRadii.smRadius,
                      ),
                      child: Icon(
                        icon,
                        size: 14,
                        color: iconColor ?? VGColors.primary,
                      ),
                    ),
                    const SizedBox(width: VGSpacing.sm),
                  ],
                  Expanded(
                    child: Text(
                      label,
                      style: VGTypography.caption.copyWith(
                        color: VGColors.textTertiary,
                        fontWeight: FontWeight.w500,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: VGSpacing.md),

              // ── Value row: metric + unit ──────────────────────────────
              Row(
                crossAxisAlignment: CrossAxisAlignment.baseline,
                textBaseline: TextBaseline.alphabetic,
                children: [
                  Text(
                    value,
                    style: VGTypography.monoLg.copyWith(
                      color: VGColors.textPrimary,
                    ),
                  ),
                  if (unit != null) ...[
                    const SizedBox(width: 4),
                    Text(
                      unit!,
                      style: VGTypography.caption.copyWith(
                        color: VGColors.textTertiary,
                      ),
                    ),
                  ],
                ],
              ),

              // ── Delta ─────────────────────────────────────────────────
              if (delta != null) ...[
                const SizedBox(height: VGSpacing.xs),
                Row(
                  children: [
                    if (deltaPositive != null)
                      Icon(
                        deltaPositive! ? Icons.arrow_upward : Icons.arrow_downward,
                        size: 12,
                        color: _deltaColor(),
                      ),
                    const SizedBox(width: 2),
                    Text(
                      delta!,
                      style: VGTypography.micro.copyWith(
                        color: _deltaColor(),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ],

              // ── Sparkline ─────────────────────────────────────────────
              if (sparklineWidget != null) ...[
                const SizedBox(height: VGSpacing.md),
                SizedBox(
                  height: 32,
                  child: sparklineWidget!,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Color _deltaColor() {
    if (deltaPositive == null) return VGColors.textSecondary;
    return deltaPositive! ? VGColors.success : VGColors.danger;
  }
}

// ── Compact Metric (for dense grids / secondary KPIs) ────────────────────────

class VGCompactMetric extends StatelessWidget {
  const VGCompactMetric({
    super.key,
    required this.label,
    required this.value,
    this.unit,
    this.color,
  });

  final String label;
  final String value;
  final String? unit;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          label,
          style: VGTypography.micro.copyWith(
            color: VGColors.textTertiary,
          ),
        ),
        const SizedBox(height: 2),
        Row(
          crossAxisAlignment: CrossAxisAlignment.baseline,
          textBaseline: TextBaseline.alphabetic,
          children: [
            Text(
              value,
              style: VGTypography.monoMd.copyWith(
                color: color ?? VGColors.textPrimary,
              ),
            ),
            if (unit != null) ...[
              const SizedBox(width: 2),
              Text(
                unit!,
                style: VGTypography.micro.copyWith(
                  color: VGColors.textTertiary,
                ),
              ),
            ],
          ],
        ),
      ],
    );
  }
}
