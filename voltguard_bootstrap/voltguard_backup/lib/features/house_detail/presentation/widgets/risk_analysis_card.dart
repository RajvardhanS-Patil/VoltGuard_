import 'package:flutter/material.dart';

import '../../../../core/theme/color_tokens.dart';
import '../../../../core/theme/electricity_flow_language.dart';
import '../../../digital_twin/application/twin_topology.dart';

class RiskAnalysisCard extends StatelessWidget {
  const RiskAnalysisCard({
    super.key,
    required this.state,
  });

  final NodeRuntimeState state;

  @override
  Widget build(BuildContext context) {
    final isHighRisk = state.anomalyScore >= 0.7;
    final color = isHighRisk ? VGColors.danger : VGColors.success;

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: VGColors.surface1,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: VGColors.borderSubtle),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'RISK & THEFT INTELLIGENCE',
            style: TextStyle(
              color: VGColors.textSecondary,
              fontSize: 12,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.0,
            ),
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              Expanded(
                child: _buildMetric(
                  'Risk Score',
                  '${(state.anomalyScore * 100).toStringAsFixed(0)} / 100',
                  color,
                ),
              ),
              Expanded(
                child: _buildMetric(
                  'Risk Trend',
                  isHighRisk ? 'Escalating' : 'Stable',
                  color,
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          if (state.flowState == FlowState.theft || state.flowState == FlowState.suspicious) ...[
            const Divider(color: VGColors.borderSubtle),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: VGColors.danger.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: VGColors.danger.withValues(alpha: 0.3)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.warning_amber, color: VGColors.danger, size: 20),
                      const SizedBox(width: 8),
                      const Text(
                        'Theft Fingerprint Detected',
                        style: TextStyle(
                          color: VGColors.danger,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  _buildMetricRow('Classification', 'Meter Bypass (Phase 2)'),
                  const SizedBox(height: 8),
                  _buildMetricRow('Confidence Score', '94.2%'),
                  const SizedBox(height: 8),
                  _buildMetricRow('Suspected Pattern', 'Off-peak continuous unmetered draw'),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildMetric(String label, String value, Color color) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(color: VGColors.textSecondary, fontSize: 13),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: TextStyle(
            color: color,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  Widget _buildMetricRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: const TextStyle(color: VGColors.textSecondary, fontSize: 13)),
        Text(value, style: const TextStyle(color: VGColors.textPrimary, fontSize: 13, fontWeight: FontWeight.w500)),
      ],
    );
  }
}
