import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/color_tokens.dart';
import '../../application/revenue_analytics_state.dart';

class RecoveryAnalyticsPanel extends ConsumerWidget {
  const RecoveryAnalyticsPanel({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final formatCurrency = NumberFormat.simpleCurrency(name: 'INR', decimalDigits: 0);
    
    final recovered = ref.watch(recoveredRevenueProvider);
    final pending = ref.watch(pendingRecoveryProvider);
    final rate = ref.watch(recoveryRateProvider);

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
            'RECOVERY ANALYTICS',
            style: TextStyle(color: VGColors.textSecondary, fontSize: 14, fontWeight: FontWeight.bold, letterSpacing: 1.5),
          ),
          const SizedBox(height: 32),
          _buildRow('Recovered Revenue', formatCurrency.format(recovered), VGColors.success),
          const Divider(height: 32, color: VGColors.borderSubtle),
          _buildRow('Pending Recovery', formatCurrency.format(pending), VGColors.warning),
          const Divider(height: 32, color: VGColors.borderSubtle),
          _buildRow('Recovery Rate', '\${rate.toStringAsFixed(1)}%', rate > 70 ? VGColors.success : VGColors.warning),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.file_download),
              label: const Text('Export Recovery Report'),
              style: ElevatedButton.styleFrom(
                backgroundColor: VGColors.surface2,
                foregroundColor: VGColors.textPrimary,
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRow(String label, String value, Color valueColor) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: const TextStyle(color: VGColors.textPrimary, fontSize: 14)),
        Text(value, style: TextStyle(color: valueColor, fontSize: 20, fontWeight: FontWeight.bold)),
      ],
    );
  }
}
