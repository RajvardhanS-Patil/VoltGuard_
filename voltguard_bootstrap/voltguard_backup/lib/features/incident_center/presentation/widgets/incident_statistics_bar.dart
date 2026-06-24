import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/color_tokens.dart';
import '../../application/incident_center_state.dart';

class IncidentStatisticsBar extends ConsumerWidget {
  const IncidentStatisticsBar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Hardcoded colonyId for demo
    final stats = ref.watch(incidentStatsProvider('sector_7g'));

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      decoration: const BoxDecoration(
        color: VGColors.surface1,
        border: Border(
          bottom: BorderSide(color: VGColors.borderSubtle),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _buildStat('Active Incidents', stats['activeIncidents'].toString(), VGColors.warning),
          _buildDivider(),
          _buildStat('Critical', stats['criticalIncidents'].toString(), VGColors.danger),
          _buildDivider(),
          _buildStat('Revenue At Risk', '₹${stats['revenueAtRisk'].toStringAsFixed(0)}', VGColors.textPrimary),
          _buildDivider(),
          _buildStat('Avg Resolution Time', stats['avgResolutionTime'].toString(), VGColors.info),
        ],
      ),
    );
  }

  Widget _buildStat(String label, String value, Color valueColor) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label.toUpperCase(),
          style: const TextStyle(
            color: VGColors.textSecondary,
            fontSize: 11,
            fontWeight: FontWeight.w600,
            letterSpacing: 1.0,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: TextStyle(
            color: valueColor,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  Widget _buildDivider() {
    return Container(
      height: 40,
      width: 1,
      color: VGColors.borderStrong,
    );
  }
}
