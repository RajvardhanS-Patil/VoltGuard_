import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/color_tokens.dart';
import '../../application/simulator_state.dart';

class SimulationResultsPanel extends ConsumerWidget {
  const SimulationResultsPanel({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final result = ref.watch(interventionSimulatorProvider);

    if (result == null) {
      return Container(
        padding: const EdgeInsets.all(32),
        decoration: BoxDecoration(
          color: VGColors.surface1,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: VGColors.borderSubtle, style: BorderStyle.solid),
        ),
        child: const Center(
          child: Column(
            children: [
              Icon(Icons.science_outlined, color: VGColors.textDisabled, size: 48),
              SizedBox(height: 16),
              Text(
                'Select an intervention action to simulate its impact on the grid.',
                textAlign: TextAlign.center,
                style: TextStyle(color: VGColors.textTertiary, fontSize: 14),
              ),
            ],
          ),
        ),
      );
    }

    final formatCurrency = NumberFormat.simpleCurrency(name: 'INR', decimalDigits: 0);

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: VGColors.primary.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: VGColors.primary.withValues(alpha: 0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.check_circle_outline, color: VGColors.success, size: 20),
              SizedBox(width: 8),
              Text(
                'SIMULATION RESULTS',
                style: TextStyle(
                  color: VGColors.success,
                  fontSize: 12,
                  letterSpacing: 1.5,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          _buildDeltaRow('Risk Score Reduction', '\${result.riskScoreDelta.toStringAsFixed(1)} pts', result.riskScoreDelta < 0),
          const Divider(height: 24, color: VGColors.borderSubtle),
          _buildDeltaRow('Revenue Recovery (Mo)', formatCurrency.format(result.revenueRecovery), result.revenueRecovery > 0),
          const Divider(height: 24, color: VGColors.borderSubtle),
          _buildDeltaRow('Colony Health (Nodes)', '+\${result.healthyNodesDelta} Healthy', result.healthyNodesDelta > 0),
          const Divider(height: 24, color: VGColors.borderSubtle),
          _buildDeltaRow('Incident Volume', '-\${result.incidentReduction} Active', result.incidentReduction > 0),
          const Divider(height: 24, color: VGColors.borderSubtle),
          _buildDeltaRow('AI Confidence Improvement', '+\${result.confidenceImprovement.toStringAsFixed(1)}%', result.confidenceImprovement > 0),
          
          const SizedBox(height: 32),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.send),
              label: const Text('Dispatch Field Team'),
              style: ElevatedButton.styleFrom(
                backgroundColor: VGColors.primary,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDeltaRow(String label, String deltaText, bool isPositiveImpact) {
    // Determine color based on whether the change is a "good" thing
    // (e.g. negative risk delta is good, positive revenue is good)
    final color = isPositiveImpact ? VGColors.success : (deltaText.contains('0') ? VGColors.textSecondary : VGColors.warning);
    final icon = deltaText.startsWith('-') ? Icons.trending_down : (deltaText.startsWith('+') ? Icons.trending_up : Icons.horizontal_rule);

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: const TextStyle(color: VGColors.textPrimary, fontSize: 14)),
        Row(
          children: [
            Text(
              deltaText,
              style: TextStyle(color: color, fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(width: 8),
            Icon(icon, color: color, size: 16),
          ],
        ),
      ],
    );
  }
}
