import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/color_tokens.dart';
import '../../application/revenue_analytics_state.dart';

class RevenueDashboardCards extends ConsumerWidget {
  const RevenueDashboardCards({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final formatCurrency = NumberFormat.simpleCurrency(name: 'INR', decimalDigits: 0);
    
    final daily = ref.watch(dailyLossProvider);
    final weekly = ref.watch(weeklyLossProvider);
    final monthly = ref.watch(monthlyLossProvider);
    final annual = ref.watch(annualProjectionProvider);

    return LayoutBuilder(
      builder: (context, constraints) {
        final isDesktop = constraints.maxWidth > 800;
        return GridView.count(
          crossAxisCount: isDesktop ? 4 : 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          childAspectRatio: isDesktop ? 1.8 : 1.5,
          children: [
            _buildCard('Daily Loss', formatCurrency.format(daily), VGColors.warning, Icons.today),
            _buildCard('Weekly Loss', formatCurrency.format(weekly), VGColors.warning, Icons.view_week),
            _buildCard('Monthly Loss', formatCurrency.format(monthly), VGColors.danger, Icons.calendar_month),
            _buildCard('Annual Projection', formatCurrency.format(annual), VGColors.danger, Icons.public),
          ],
        );
      },
    );
  }

  Widget _buildCard(String title, String value, Color color, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: VGColors.surface1,
        borderRadius: BorderRadius.circular(16),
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
                style: const TextStyle(color: VGColors.textSecondary, fontSize: 11, fontWeight: FontWeight.bold, letterSpacing: 1.0),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            value,
            style: TextStyle(color: color, fontSize: 28, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}
