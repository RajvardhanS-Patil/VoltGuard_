import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/color_tokens.dart';
import 'widgets/colony_health_panel.dart';
import 'widgets/recovery_analytics_panel.dart';
import 'widgets/revenue_ai_insight.dart';
import 'widgets/revenue_dashboard_cards.dart';
import 'widgets/risk_analytics_charts.dart';
import 'widgets/theft_impact_charts.dart';

class RevenueAnalyticsPage extends StatelessWidget {
  const RevenueAnalyticsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: VGColors.canvas,
      appBar: AppBar(
        backgroundColor: VGColors.surface0,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: VGColors.textPrimary),
          onPressed: () => context.pop(),
        ),
        title: const Text(
          'REVENUE ANALYTICS',
          style: TextStyle(
            color: VGColors.textSecondary,
            fontSize: 14,
            letterSpacing: 2.0,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.file_download, color: VGColors.textPrimary),
            tooltip: 'Export Report',
            onPressed: () {},
          ),
          const SizedBox(width: 16),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(32.0),
        child: LayoutBuilder(
          builder: (context, constraints) {
            final isDesktop = constraints.maxWidth > 1000;

            if (isDesktop) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const RevenueDashboardCards(),
                  const SizedBox(height: 32),
                  const Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(flex: 7, child: TheftImpactCharts()),
                      SizedBox(width: 32),
                      Expanded(flex: 3, child: ColonyHealthPanel()),
                    ],
                  ),
                  const SizedBox(height: 32),
                  const Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(flex: 7, child: RiskAnalyticsCharts()),
                      SizedBox(width: 32),
                      Expanded(flex: 3, child: RecoveryAnalyticsPanel()),
                    ],
                  ),
                  const SizedBox(height: 32),
                  const RevenueAiInsight(),
                ],
              );
            } else {
              return const Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  RevenueDashboardCards(),
                  SizedBox(height: 32),
                  TheftImpactCharts(),
                  SizedBox(height: 32),
                  RiskAnalyticsCharts(),
                  SizedBox(height: 32),
                  ColonyHealthPanel(),
                  SizedBox(height: 32),
                  RecoveryAnalyticsPanel(),
                  SizedBox(height: 32),
                  RevenueAiInsight(),
                ],
              );
            }
          },
        ),
      ),
    );
  }
}
