import 'package:flutter/material.dart';

import '../../../../core/theme/color_tokens.dart';

import '../../../../../shared/widgets/voltguard_card.dart';

class AiInsightCard extends StatelessWidget {
  const AiInsightCard({super.key});

  @override
  Widget build(BuildContext context) {
    return VoltGuardCard(
      padding: EdgeInsets.zero,
      backgroundColor: VGColors.surface1,
      child: Stack(
        children: [
          // Subtle animated gradient background could go here
          Positioned(
            right: -20,
            top: -20,
            child: Icon(
              Icons.auto_awesome,
              size: 100,
              color: VGColors.primaryMuted.withValues(alpha: 0.05),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(Icons.auto_awesome, color: VGColors.primary, size: 18),
                    const SizedBox(width: 8),
                    Text(
                      'AI INSIGHT'.toUpperCase(),
                      style: const TextStyle(
                        color: VGColors.primary,
                        fontSize: 11,
                        letterSpacing: 1.0,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                const Text(
                  'Theft Signature Identified',
                  style: TextStyle(
                    color: VGColors.textPrimary,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Pattern matching suggests a 94% probability of meter bypass at House E (Sector 7-G) during off-peak hours over the last 48 hours.',
                  style: TextStyle(
                    color: VGColors.textSecondary,
                    fontSize: 13,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 16),
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.arrow_forward, size: 16),
                    label: const Text('View Analysis'),
                    style: TextButton.styleFrom(
                      foregroundColor: VGColors.primary,
                    ),
                  ),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
