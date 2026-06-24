import 'package:flutter/material.dart';

import '../../../../core/theme/color_tokens.dart';

import '../../../../../shared/widgets/voltguard_card.dart';

class MetricCard extends StatelessWidget {
  const MetricCard({
    super.key,
    required this.title,
    required this.value,
    required this.subtitle,
    this.trend,
    this.icon,
    this.statusColor = VGColors.primary,
  });

  final String title;
  final String value;
  final String subtitle;
  final String? trend;
  final IconData? icon;
  final Color statusColor;

  @override
  Widget build(BuildContext context) {
    return VoltGuardCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    '[ ${title.toUpperCase()} ]',
                    style: const TextStyle(
                      color: VGColors.textSecondary,
                      fontSize: 11,
                      letterSpacing: 0.8,
                      fontWeight: FontWeight.w600,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                if (icon != null) ...[
                  const SizedBox(width: 8),
                  Icon(icon, size: 16, color: statusColor),
                ],
              ],
            ),
            const SizedBox(height: 12),
            Expanded(
              child: Container(
                alignment: Alignment.centerLeft,
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    value,
                    style: const TextStyle(
                      color: VGColors.textPrimary,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      height: 1.0,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                if (trend != null) ...[
                  Text(
                    trend!,
                    style: TextStyle(
                      color: trend!.startsWith('-') ? VGColors.danger : VGColors.success,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(width: 8),
                ],
                Expanded(
                  child: Text(
                    subtitle,
                    style: const TextStyle(
                      color: VGColors.textTertiary,
                      fontSize: 12,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ],
        ),
    );
  }
}
