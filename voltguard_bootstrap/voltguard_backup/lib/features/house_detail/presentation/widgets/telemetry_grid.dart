import 'package:flutter/material.dart';

import '../../../../core/theme/color_tokens.dart';
import '../../../digital_twin/application/twin_topology.dart';

class TelemetryGrid extends StatelessWidget {
  const TelemetryGrid({
    super.key,
    required this.state,
  });

  final NodeRuntimeState state;

  @override
  Widget build(BuildContext context) {
    // Derive dynamic values from the live NodeRuntimeState
    final voltageVal = 230.0 - (state.loadFactor * 2.5); // Slight voltage drop under load
    final currentVal = 10.0 * state.loadFactor; 
    final powerVal = (voltageVal * currentVal) / 1000.0;

    final voltage = voltageVal.toStringAsFixed(1);
    final current = currentVal.toStringAsFixed(1);
    final power = powerVal.toStringAsFixed(2);
    final load = '\${(state.loadFactor * 100).toStringAsFixed(0)}%';

    return GridView.count(
      crossAxisCount: 2,
      crossAxisSpacing: 16,
      mainAxisSpacing: 16,
      childAspectRatio: 1.5,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      children: [
        _buildTelemetryCard('Voltage', voltage, 'V', Icons.bolt, VGColors.info),
        _buildTelemetryCard('Current', current, 'A', Icons.waves, VGColors.accent),
        _buildTelemetryCard('Power', power, 'kW', Icons.power, VGColors.warning),
        _buildTelemetryCard('Load Factor', load, '', Icons.speed, state.loadFactor > 1.0 ? VGColors.danger : VGColors.success),
      ],
    );
  }

  Widget _buildTelemetryCard(String title, String value, String unit, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: VGColors.surface1,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: VGColors.borderSubtle),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            children: [
              Icon(icon, size: 16, color: color),
              const SizedBox(width: 8),
              Text(
                title.toUpperCase(),
                style: const TextStyle(
                  color: VGColors.textSecondary,
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(
                value,
                style: const TextStyle(
                  color: VGColors.textPrimary,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              if (unit.isNotEmpty) ...[
                const SizedBox(width: 4),
                Text(
                  unit,
                  style: const TextStyle(
                    color: VGColors.textTertiary,
                    fontSize: 14,
                  ),
                ),
              ]
            ],
          ),
        ],
      ),
    );
  }
}
