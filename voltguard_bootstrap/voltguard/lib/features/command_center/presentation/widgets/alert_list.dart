import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/routing/route_paths.dart';
import '../../../../core/theme/color_tokens.dart';
import '../../application/dashboard_providers.dart';

import '../../../../../shared/widgets/voltguard_card.dart';

class AlertList extends StatelessWidget {
  const AlertList({super.key, required this.alerts});

  final List<Alert> alerts;

  Color _getColorForSeverity(String severity) {
    switch (severity) {
      case 'critical':
        return VGColors.danger;
      case 'warning':
        return VGColors.warning;
      case 'info':
      default:
        return VGColors.info;
    }
  }

  @override
  Widget build(BuildContext context) {
    return VoltGuardCard(
      padding: EdgeInsets.zero,
      backgroundColor: VGColors.surface1,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'RECENT ALERTS'.toUpperCase(),
                  style: const TextStyle(
                    color: VGColors.textSecondary,
                    fontSize: 11,
                    letterSpacing: 0.8,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                TextButton(
                  onPressed: () {
                    context.push(RoutePaths.incidentCenter);
                  },
                  style: TextButton.styleFrom(
                    minimumSize: Size.zero,
                    padding: EdgeInsets.zero,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    foregroundColor: VGColors.primary,
                    textStyle: const TextStyle(fontSize: 12),
                  ),
                  child: const Text('View All'),
                )
              ],
            ),
          ),
          const Divider(height: 1, color: VGColors.borderSubtle),
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: alerts.length,
            separatorBuilder: (context, index) => const Divider(
              height: 1,
              color: VGColors.borderSubtle,
            ),
            itemBuilder: (context, index) {
              final alert = alerts[index];
              final color = _getColorForSeverity(alert.severity);
              return InkWell(
                onTap: () {},
                hoverColor: VGColors.surfaceHover,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  child: Row(
                    children: [
                      Container(
                        width: 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: color,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: color.withValues(alpha: 0.4),
                              blurRadius: 4,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          alert.title,
                          style: const TextStyle(
                            color: VGColors.textPrimary,
                            fontSize: 13,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        alert.time,
                        style: const TextStyle(
                          color: VGColors.textTertiary,
                          fontSize: 11,
                          fontFamily: 'monospace',
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
