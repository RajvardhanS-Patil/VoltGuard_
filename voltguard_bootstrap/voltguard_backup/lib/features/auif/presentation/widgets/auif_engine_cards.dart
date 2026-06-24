import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/color_tokens.dart';
import '../../application/auif_engine.dart';
import '../../domain/auif_models.dart';

class FingerprintEngineCard extends ConsumerWidget {
  const FingerprintEngineCard({super.key, required this.nodeId});
  final String nodeId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final fingerprint = ref.watch(auifFingerprintProvider(nodeId));
    return _buildAuifCard(
      title: 'THEFT FINGERPRINTING ENGINE',
      icon: Icons.fingerprint,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildRow('Classification', fingerprint.classification, VGColors.danger, isBold: true),
          const SizedBox(height: 12),
          _buildConfidenceBar('Confidence', fingerprint.confidenceScore),
          const SizedBox(height: 16),
          const Text('Evidence:', style: TextStyle(color: VGColors.textSecondary, fontSize: 12)),
          const SizedBox(height: 8),
          ...fingerprint.evidence.map((e) => _buildBullet(e)),
        ],
      ),
    );
  }
}

class RiskEvolutionCard extends ConsumerWidget {
  const RiskEvolutionCard({super.key, required this.targetId});
  final String targetId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final risk = ref.watch(auifRiskEvolutionProvider(targetId));
    return _buildAuifCard(
      title: 'RISK EVOLUTION ENGINE',
      icon: Icons.trending_up,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildMetricCol('Historical', risk.historicalRisk.toString(), VGColors.success),
              const Icon(Icons.arrow_right_alt, color: VGColors.textDisabled),
              _buildMetricCol('Current', risk.currentRisk.toString(), VGColors.warning),
              const Icon(Icons.arrow_right_alt, color: VGColors.textDisabled),
              _buildMetricCol('Predicted', risk.predictedRisk.toString(), VGColors.danger),
            ],
          ),
          const SizedBox(height: 24),
          _buildRow('Trajectory', risk.trajectory, VGColors.danger),
          const SizedBox(height: 12),
          _buildConfidenceBar('Escalation Prob.', risk.escalationProbability, color: VGColors.warning),
        ],
      ),
    );
  }
}

class CorrelationEngineCard extends ConsumerWidget {
  const CorrelationEngineCard({super.key, required this.colonyId});
  final String colonyId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final correlation = ref.watch(auifColonyCorrelationProvider(colonyId));
    return _buildAuifCard(
      title: 'COLONY CORRELATION ENGINE',
      icon: Icons.hub,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildConfidenceBar('Correlation Score', correlation.correlationScore, color: VGColors.accent),
          const SizedBox(height: 16),
          _buildRow('Cluster Detected', correlation.clusterDetected ? 'YES' : 'NO', correlation.clusterDetected ? VGColors.danger : VGColors.success),
          const SizedBox(height: 12),
          _buildRow('Affected Neighbors', correlation.affectedNeighbors.toString(), VGColors.warning),
          const SizedBox(height: 12),
          _buildRow('Propagation Rate', correlation.riskPropagationRate, VGColors.danger),
        ],
      ),
    );
  }
}

class PriorityIndexCard extends ConsumerWidget {
  const PriorityIndexCard({super.key, required this.incidentId});
  final String incidentId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final priority = ref.watch(auifPriorityIndexProvider(incidentId));
    return _buildAuifCard(
      title: 'INVESTIGATION PRIORITY INDEX',
      icon: Icons.priority_high,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('PRIORITY SCORE', style: TextStyle(color: VGColors.textSecondary, fontSize: 10)),
                  Text(priority.priorityScore.toString(), style: const TextStyle(color: VGColors.danger, fontSize: 32, fontWeight: FontWeight.bold)),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: VGColors.danger.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: VGColors.danger),
                ),
                child: Text(
                  'RANK #\${priority.ranking} - \${priority.queueStatus}',
                  style: const TextStyle(color: VGColors.danger, fontSize: 12, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class RecommendationEngineCard extends ConsumerWidget {
  const RecommendationEngineCard({super.key, required this.targetId});
  final String targetId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final recs = ref.watch(auifRecommendationProvider(targetId));
    return _buildAuifCard(
      title: 'RECOMMENDATION ENGINE',
      icon: Icons.lightbulb,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Recommended Actions:', style: TextStyle(color: VGColors.textSecondary, fontSize: 12)),
          const SizedBox(height: 8),
          ...recs.recommendedActions.map((e) => _buildBullet(e, icon: Icons.check_circle_outline, color: VGColors.success)),
          const SizedBox(height: 16),
          const Text('Suggested Inspections:', style: TextStyle(color: VGColors.textSecondary, fontSize: 12)),
          const SizedBox(height: 8),
          ...recs.suggestedInspections.map((e) => _buildBullet(e, icon: Icons.search, color: VGColors.info)),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: VGColors.primary.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: VGColors.primary.withValues(alpha: 0.3)),
            ),
            child: Row(
              children: [
                const Icon(Icons.account_tree, color: VGColors.primary, size: 16),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    recs.resourceAllocationAdvice,
                    style: const TextStyle(color: VGColors.primary, fontSize: 12, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}


// --- Helper UI Methods ---

Widget _buildAuifCard({required String title, required IconData icon, required Widget child}) {
  return Container(
    decoration: BoxDecoration(
      color: VGColors.surface1,
      borderRadius: BorderRadius.circular(16),
      border: Border.all(color: VGColors.primary.withValues(alpha: 0.3)),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color: VGColors.primary.withValues(alpha: 0.05),
            borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
            border: Border(bottom: BorderSide(color: VGColors.primary.withValues(alpha: 0.2))),
          ),
          child: Row(
            children: [
              Icon(icon, color: VGColors.primary, size: 16),
              const SizedBox(width: 8),
              Text(title, style: const TextStyle(color: VGColors.primary, fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 1.0)),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(20),
          child: child,
        ),
      ],
    ),
  );
}

Widget _buildRow(String label, String value, Color valueColor, {bool isBold = false}) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Text(label, style: const TextStyle(color: VGColors.textSecondary, fontSize: 13)),
      Text(value, style: TextStyle(color: valueColor, fontSize: 14, fontWeight: isBold ? FontWeight.bold : FontWeight.normal)),
    ],
  );
}

Widget _buildConfidenceBar(String label, double value, {Color color = VGColors.danger}) {
  return Row(
    children: [
      SizedBox(width: 100, child: Text(label, style: const TextStyle(color: VGColors.textSecondary, fontSize: 12))),
      Expanded(
        child: ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: LinearProgressIndicator(
            value: value / 100,
            backgroundColor: VGColors.surface3,
            valueColor: AlwaysStoppedAnimation<Color>(color),
            minHeight: 6,
          ),
        ),
      ),
      const SizedBox(width: 12),
      Text('\${value.toStringAsFixed(1)}%', style: TextStyle(color: color, fontSize: 12, fontWeight: FontWeight.bold)),
    ],
  );
}

Widget _buildMetricCol(String label, String value, Color valueColor) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.center,
    children: [
      Text(label, style: const TextStyle(color: VGColors.textTertiary, fontSize: 10)),
      const SizedBox(height: 4),
      Text(value, style: TextStyle(color: valueColor, fontSize: 18, fontWeight: FontWeight.bold)),
    ],
  );
}

Widget _buildBullet(String text, {IconData icon = Icons.arrow_right, Color color = VGColors.textSecondary}) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 6.0),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 16, color: color),
        const SizedBox(width: 8),
        Expanded(child: Text(text, style: const TextStyle(color: VGColors.textPrimary, fontSize: 13, height: 1.4))),
      ],
    ),
  );
}
