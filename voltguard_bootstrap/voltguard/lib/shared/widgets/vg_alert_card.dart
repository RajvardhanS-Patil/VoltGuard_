import 'package:flutter/material.dart';
import 'voltguard_card.dart';
import '../../core/theme/color_tokens.dart';
import '../../core/theme/typography.dart';
import '../../core/theme/spacing.dart';

enum VGAlertLevel { info, success, warning, critical }

class VGAlertCard extends StatelessWidget {
  const VGAlertCard({
    super.key,
    required this.level,
    required this.title,
    required this.message,
    this.actionLabel,
    this.onAction,
  });

  final VGAlertLevel level;
  final String title;
  final String message;
  final String? actionLabel;
  final VoidCallback? onAction;

  Color get _accentColor {
    switch (level) {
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
    switch (level) {
      case VGAlertLevel.info:
        return Icons.info_outline;
      case VGAlertLevel.success:
        return Icons.check_circle_outline;
      case VGAlertLevel.warning:
        return Icons.warning_amber;
      case VGAlertLevel.critical:
        return Icons.error_outline;
    }
  }

  @override
  Widget build(BuildContext context) {
    return VoltGuardCard(
      padding: EdgeInsets.zero,
      backgroundColor: level == VGAlertLevel.critical ? VGColors.dangerMuted : VGColors.surface1,
      child: IntrinsicHeight(
        child: Row(
          children: [
            Container(
              width: 4,
              color: _accentColor,
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(VGSpacing.lg),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(_icon, size: 16, color: _accentColor),
                        const SizedBox(width: VGSpacing.sm),
                        Expanded(
                          child: Text(
                            title,
                            style: VGTypography.titleMd.copyWith(
                              color: VGColors.textPrimary,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: VGSpacing.xs),
                    Text(
                      message,
                      style: VGTypography.bodyMd.copyWith(
                        color: VGColors.textSecondary,
                      ),
                    ),
                    if (actionLabel != null && onAction != null) ...[
                      const SizedBox(height: VGSpacing.md),
                      GestureDetector(
                        onTap: onAction,
                        child: Text(
                          actionLabel!,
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
