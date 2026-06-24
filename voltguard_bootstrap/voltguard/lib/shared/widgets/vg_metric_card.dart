import 'package:flutter/material.dart';
import 'voltguard_card.dart';
import '../../core/theme/color_tokens.dart';
import '../../core/theme/typography.dart';
import '../../core/theme/spacing.dart';

class VGMetricCard extends StatelessWidget {
  const VGMetricCard({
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

  final String label;
  final String value;
  final String? unit;
  final String? delta;
  final bool? deltaPositive;
  final IconData? icon;
  final Color? iconColor;
  final Widget? sparklineWidget;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return VoltGuardCard(
      onTap: onTap,
      padding: const EdgeInsets.all(VGSpacing.cardPadding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              if (icon != null) ...[
                Icon(
                  icon,
                  size: 16,
                  color: iconColor ?? VGColors.primary,
                ),
                const SizedBox(width: VGSpacing.sm),
              ],
              Expanded(
                child: Text(
                  label,
                  style: VGTypography.caption.copyWith(
                    color: VGColors.textSecondary,
                    fontWeight: FontWeight.w500,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          const SizedBox(height: VGSpacing.md),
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
                const SizedBox(width: 4),
                Text(
                  delta!,
                  style: VGTypography.monoXs.copyWith(
                    color: _deltaColor(),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ],
          if (sparklineWidget != null) ...[
            const SizedBox(height: VGSpacing.md),
            SizedBox(
              height: 32,
              child: sparklineWidget!,
            ),
          ],
        ],
      ),
    );
  }

  Color _deltaColor() {
    if (deltaPositive == null) return VGColors.textSecondary;
    return deltaPositive! ? VGColors.success : VGColors.danger;
  }
}
