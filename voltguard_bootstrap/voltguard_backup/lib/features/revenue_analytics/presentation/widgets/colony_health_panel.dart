import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/color_tokens.dart';
import '../../application/revenue_analytics_state.dart';

class ColonyHealthPanel extends ConsumerWidget {
  const ColonyHealthPanel({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final healthy = ref.watch(healthyNodesProvider);
    final suspicious = ref.watch(suspiciousNodesProvider);
    final theft = ref.watch(theftNodesProvider);
    final offline = ref.watch(offlineNodesProvider);
    final total = healthy + suspicious + theft + offline;

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: VGColors.surface1,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: VGColors.borderSubtle),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'COLONY HEALTH (NODES)',
            style: TextStyle(color: VGColors.textSecondary, fontSize: 14, fontWeight: FontWeight.bold, letterSpacing: 1.5),
          ),
          const SizedBox(height: 32),
          _buildHealthBar(healthy, total, VGColors.success),
          const SizedBox(height: 16),
          _buildRow('Healthy Nodes', healthy, VGColors.success),
          
          const Divider(height: 24, color: VGColors.borderSubtle),
          
          _buildHealthBar(suspicious, total, VGColors.warning),
          const SizedBox(height: 16),
          _buildRow('Suspicious Nodes', suspicious, VGColors.warning),
          
          const Divider(height: 24, color: VGColors.borderSubtle),
          
          _buildHealthBar(theft, total, VGColors.danger),
          const SizedBox(height: 16),
          _buildRow('Theft Nodes', theft, VGColors.danger),

          const Divider(height: 24, color: VGColors.borderSubtle),
          
          _buildHealthBar(offline, total, VGColors.textDisabled),
          const SizedBox(height: 16),
          _buildRow('Offline Nodes', offline, VGColors.textDisabled),
        ],
      ),
    );
  }

  Widget _buildHealthBar(int count, int total, Color color) {
    final fraction = total > 0 ? count / total : 0.0;
    return ClipRRect(
      borderRadius: BorderRadius.circular(4),
      child: LinearProgressIndicator(
        value: fraction,
        backgroundColor: VGColors.surface3,
        valueColor: AlwaysStoppedAnimation<Color>(color),
        minHeight: 8,
      ),
    );
  }

  Widget _buildRow(String label, int value, Color color) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Icon(Icons.circle, size: 8, color: color),
            const SizedBox(width: 8),
            Text(label, style: const TextStyle(color: VGColors.textPrimary, fontSize: 13)),
          ],
        ),
        Text(value.toString(), style: const TextStyle(color: VGColors.textPrimary, fontSize: 16, fontWeight: FontWeight.bold)),
      ],
    );
  }
}
