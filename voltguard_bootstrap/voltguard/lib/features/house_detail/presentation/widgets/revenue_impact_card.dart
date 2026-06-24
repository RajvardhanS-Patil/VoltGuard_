import 'package:flutter/material.dart';

import '../../../../core/theme/color_tokens.dart';

class RevenueImpactCard extends StatelessWidget {
  const RevenueImpactCard({super.key});

  @override
  Widget build(BuildContext context) {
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
            'REVENUE IMPACT',
            style: TextStyle(
              color: VGColors.textSecondary,
              fontSize: 12,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.0,
            ),
          ),
          const SizedBox(height: 24),
          _buildImpactRow('Estimated Daily Loss', '₹3,500.00', VGColors.warning),
          const SizedBox(height: 12),
          const Divider(color: VGColors.borderSubtle),
          const SizedBox(height: 12),
          _buildImpactRow('Estimated Monthly Loss', '₹105,000.00', VGColors.danger),
          const SizedBox(height: 12),
          const Divider(color: VGColors.borderSubtle),
          const SizedBox(height: 12),
          _buildImpactRow('Estimated Annual Loss', '₹1,260,000.00', VGColors.danger),
        ],
      ),
    );
  }

  Widget _buildImpactRow(String label, String value, Color valueColor) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: VGColors.textPrimary,
            fontSize: 14,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            color: valueColor,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}
