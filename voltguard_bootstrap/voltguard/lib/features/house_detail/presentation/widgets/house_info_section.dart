import 'package:flutter/material.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/color_tokens.dart';
import '../../../../core/theme/electricity_flow_language.dart';
import '../../../auif/application/auif_engine.dart';
import '../../../digital_twin/application/twin_topology.dart';

class HouseInfoSection extends ConsumerWidget {
  const HouseInfoSection({
    super.key,
    required this.node,
    required this.state,
  });

  final TwinNode node;
  final NodeRuntimeState state;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final flowSpec = ElectricityFlowLanguage.specFor(state.flowState);
    final fingerprint = ref.watch(auifFingerprintProvider(node.id));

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
          Row(
            children: [
              Icon(Icons.home, color: VGColors.textPrimary, size: 28),
              const SizedBox(width: 12),
              Text(
                node.label,
                style: const TextStyle(
                  color: VGColors.textPrimary,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: flowSpec.color.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: flowSpec.color.withValues(alpha: 0.3)),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: flowSpec.color,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: flowSpec.color.withValues(alpha: 0.5),
                            blurRadius: 4,
                          )
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      _formatFlowState(state.flowState),
                      style: TextStyle(
                        color: flowSpec.color,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              _buildInfoItem('Connection', 'Active - Sector 7G'),
              const SizedBox(width: 48),
              _buildInfoItem('Consumer Type', node.metadata['Consumer Class'] ?? 'Residential'),
              const SizedBox(width: 48),
              _buildInfoItem('Smart Meter', node.id.replaceAll('house_', 'SM-')),
              const Spacer(),
              if (state.flowState == FlowState.theft || state.flowState == FlowState.suspicious)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    color: VGColors.danger.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: VGColors.danger.withValues(alpha: 0.3)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.fingerprint, color: VGColors.danger, size: 16),
                          const SizedBox(width: 8),
                          Text(
                            fingerprint.classification.toUpperCase(),
                            style: const TextStyle(color: VGColors.danger, fontSize: 12, fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'AUIF CONFIDENCE: \${fingerprint.confidenceScore.toStringAsFixed(1)}%',
                        style: const TextStyle(color: VGColors.textSecondary, fontSize: 10, letterSpacing: 1.0),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildInfoItem(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label.toUpperCase(),
          style: const TextStyle(
            color: VGColors.textSecondary,
            fontSize: 11,
            letterSpacing: 0.5,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            color: VGColors.textPrimary,
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  String _formatFlowState(FlowState flowState) {
    switch (flowState) {
      case FlowState.normal: return 'NORMAL';
      case FlowState.highConsumption: return 'HIGH USAGE';
      case FlowState.suspicious: return 'SUSPICIOUS';
      case FlowState.theft: return 'CONFIRMED THEFT';
      case FlowState.offline: return 'OFFLINE';
    }
  }
}
