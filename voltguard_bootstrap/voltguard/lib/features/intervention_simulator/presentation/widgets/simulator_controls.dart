import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/color_tokens.dart';
import '../../../auif/application/auif_engine.dart';
import '../../application/simulator_state.dart';

class SimulatorControls extends ConsumerWidget {
  const SimulatorControls({
    super.key,
    required this.nodeId,
  });

  final String nodeId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notifier = ref.read(interventionSimulatorProvider.notifier);
    final recommendation = ref.watch(auifRecommendationProvider(nodeId));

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
          const Row(
            children: [
              Icon(Icons.science, color: VGColors.accent, size: 20),
              SizedBox(width: 8),
              Text(
                'SIMULATION ACTIONS',
                style: TextStyle(
                  color: VGColors.textSecondary,
                  fontSize: 12,
                  letterSpacing: 1.5,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: VGColors.success.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: VGColors.success.withValues(alpha: 0.3)),
            ),
            child: Row(
              children: [
                const Icon(Icons.lightbulb, color: VGColors.success, size: 16),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'AUIF RECOMMENDS: \${recommendation.recommendedActions.first.toUpperCase()}',
                    style: const TextStyle(color: VGColors.success, fontSize: 12, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          _buildActionButton(
            context,
            icon: Icons.search,
            label: 'Inspect House',
            onPressed: () => notifier.simulateAction(InterventionAction.inspectHouse, nodeId),
          ),
          _buildActionButton(
            context,
            icon: Icons.build,
            label: 'Repair Meter',
            onPressed: () => notifier.simulateAction(InterventionAction.repairMeter, nodeId),
          ),
          _buildActionButton(
            context,
            icon: Icons.link_off,
            label: 'Remove Illegal Connection',
            color: VGColors.danger,
            onPressed: () => notifier.simulateAction(InterventionAction.removeIllegalConnection, nodeId),
          ),
          _buildActionButton(
            context,
            icon: Icons.cable,
            label: 'Replace Feeder Segment',
            onPressed: () => notifier.simulateAction(InterventionAction.replaceFeederSegment, nodeId),
          ),
          _buildActionButton(
            context,
            icon: Icons.visibility,
            label: 'Increase Monitoring',
            onPressed: () => notifier.simulateAction(InterventionAction.increaseMonitoring, nodeId),
          ),
          const Divider(height: 32, color: VGColors.borderSubtle),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: () => notifier.resetSimulation(),
              icon: const Icon(Icons.refresh, size: 16),
              label: const Text('Reset Simulation'),
              style: OutlinedButton.styleFrom(
                foregroundColor: VGColors.textSecondary,
                side: const BorderSide(color: VGColors.borderSubtle),
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton(
    BuildContext context, {
    required IconData icon,
    required String label,
    required VoidCallback onPressed,
    Color color = VGColors.primary,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: SizedBox(
        width: double.infinity,
        child: ElevatedButton.icon(
          onPressed: onPressed,
          icon: Icon(icon, size: 18),
          label: Align(
            alignment: Alignment.centerLeft,
            child: Text(label),
          ),
          style: ElevatedButton.styleFrom(
            backgroundColor: color.withValues(alpha: 0.1),
            foregroundColor: color,
            elevation: 0,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
              side: BorderSide(color: color.withValues(alpha: 0.3)),
            ),
          ),
        ),
      ),
    );
  }
}
