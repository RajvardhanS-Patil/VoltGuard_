import 'package:flutter/material.dart';

import '../../../../core/theme/color_tokens.dart';

class SimulationControls extends StatelessWidget {
  const SimulationControls({
    super.key,
    required this.isSimulating,
    required this.currentStep,
    required this.onToggleSimulation,
    required this.onNextStep,
    required this.onPrevStep,
  });

  final bool isSimulating;
  final int currentStep;
  final VoidCallback onToggleSimulation;
  final VoidCallback onNextStep;
  final VoidCallback onPrevStep;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: VGColors.surface1.withValues(alpha: 0.9),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: VGColors.borderSubtle),
        boxShadow: const [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 8,
            offset: Offset(0, 2),
          )
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            icon: const Icon(Icons.skip_previous, color: VGColors.textPrimary),
            onPressed: onPrevStep,
            tooltip: 'Previous Scenario',
          ),
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 8),
            decoration: const BoxDecoration(
              color: VGColors.primary,
              shape: BoxShape.circle,
            ),
            child: IconButton(
              icon: Icon(
                isSimulating ? Icons.pause : Icons.play_arrow,
                color: Colors.white,
              ),
              onPressed: onToggleSimulation,
              tooltip: isSimulating ? 'Pause Simulation' : 'Play Simulation',
            ),
          ),
          IconButton(
            icon: const Icon(Icons.skip_next, color: VGColors.textPrimary),
            onPressed: onNextStep,
            tooltip: 'Next Scenario',
          ),
          const SizedBox(width: 16),
          Text(
            'Step $currentStep / 5',
            style: const TextStyle(
              color: VGColors.textSecondary,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
