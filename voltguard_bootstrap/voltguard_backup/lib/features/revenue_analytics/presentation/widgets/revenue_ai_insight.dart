import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/color_tokens.dart';
import '../../../auif/application/auif_engine.dart';
import '../../application/revenue_analytics_state.dart';

class RevenueAiInsight extends ConsumerWidget {
  const RevenueAiInsight({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final aiInsightAsync = ref.watch(revenueAiInsightProvider);
    final riskEvolution = ref.watch(auifRiskEvolutionProvider('global'));

    return Container(
      decoration: BoxDecoration(
        color: VGColors.surface1,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: VGColors.primary.withValues(alpha: 0.5)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: VGColors.primary.withValues(alpha: 0.1),
              borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
              border: Border(bottom: BorderSide(color: VGColors.primary.withValues(alpha: 0.3))),
            ),
            child: Row(
              children: [
                const Icon(Icons.auto_awesome, color: VGColors.primary),
                const SizedBox(width: 12),
                const Text(
                  'AI REVENUE FORECAST',
                  style: TextStyle(
                    color: VGColors.primary,
                    fontSize: 14,
                    letterSpacing: 1.5,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(24),
            child: aiInsightAsync.when(
              data: (data) => Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    data['forecast'] as String,
                    style: const TextStyle(color: VGColors.textPrimary, fontSize: 16, height: 1.5),
                  ),
                  const SizedBox(height: 32),
                  const Text(
                    'AUIF RISK EVOLUTION',
                    style: TextStyle(color: VGColors.textSecondary, fontSize: 11, fontWeight: FontWeight.bold, letterSpacing: 1.0),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      const Icon(Icons.warning_amber_rounded, color: VGColors.warning, size: 20),
                      const SizedBox(width: 8),
                      Text(
                        'Escalation Probability: \${riskEvolution.escalationProbability.toStringAsFixed(1)}%',
                        style: const TextStyle(color: VGColors.warning, fontSize: 14, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(width: 16),
                      Text(
                        'Trajectory: \${riskEvolution.trajectory}',
                        style: const TextStyle(color: VGColors.textPrimary, fontSize: 14),
                      ),
                    ],
                  ),
                  const SizedBox(height: 32),
                  const Text(
                    'HIGH PRIORITY ZONES',
                    style: TextStyle(color: VGColors.textSecondary, fontSize: 11, fontWeight: FontWeight.bold, letterSpacing: 1.0),
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: (data['priorityZones'] as List<String>).map((zone) => Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: VGColors.danger.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: VGColors.danger),
                      ),
                      child: Text(zone, style: const TextStyle(color: VGColors.danger, fontSize: 12, fontWeight: FontWeight.bold)),
                    )).toList(),
                  ),
                  const SizedBox(height: 32),
                  const Text(
                    'SUGGESTED RECOVERY ACTIONS',
                    style: TextStyle(color: VGColors.textSecondary, fontSize: 11, fontWeight: FontWeight.bold, letterSpacing: 1.0),
                  ),
                  const SizedBox(height: 12),
                  ...(data['suggestedActions'] as List<String>).map((action) => Padding(
                    padding: const EdgeInsets.only(bottom: 8.0),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Padding(
                          padding: EdgeInsets.only(top: 4.0),
                          child: Icon(Icons.arrow_right, color: VGColors.primary, size: 20),
                        ),
                        const SizedBox(width: 8),
                        Expanded(child: Text(action, style: const TextStyle(color: VGColors.textSecondary, fontSize: 14, height: 1.4))),
                      ],
                    ),
                  )),
                ],
              ),
              loading: () => const Center(child: Padding(padding: EdgeInsets.all(40), child: CircularProgressIndicator())),
              error: (err, stack) => Text('Error loading AI insights: \$err', style: const TextStyle(color: VGColors.danger)),
            ),
          ),
        ],
      ),
    );
  }
}
