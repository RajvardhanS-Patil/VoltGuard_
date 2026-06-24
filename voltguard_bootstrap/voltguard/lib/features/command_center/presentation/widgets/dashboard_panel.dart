import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/routing/route_paths.dart';
import '../../../../core/theme/color_tokens.dart';
import '../../application/dashboard_providers.dart';
import 'ai_insight_card.dart';
import 'alert_list.dart';
import 'metric_card.dart';

class DashboardPanel extends ConsumerWidget {
  final ScrollController? scrollController;
  
  const DashboardPanel({super.key, this.scrollController});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Watch providers to trigger rebuilds on mock simulation updates
    final networkHealth = ref.watch(networkHealthProvider);
    final activeIncidents = ref.watch(activeIncidentsProvider);
    final riskScore = ref.watch(riskScoreProvider);
    final revenueImpact = ref.watch(revenueImpactProvider);
    final alerts = ref.watch(recentAlertsProvider);
    
    // Ensure the simulator is running
    ref.watch(dashboardSimulatorProvider);

    return Container(
      color: Colors.transparent,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final isMobile = constraints.maxWidth < 600;
          
          final metricCards = [
            MetricCard(
              title: 'GRID HEALTH',
              value: '${networkHealth.toStringAsFixed(1)}%',
              subtitle: 'Operational',
              icon: Icons.monitor_heart,
              statusColor: networkHealth > 95 ? VGColors.success : VGColors.warning,
            ),
            MetricCard(
              title: 'ACTIVE INCIDENTS',
              value: activeIncidents.toString(),
              subtitle: 'Pending resolution',
              icon: Icons.warning_amber,
              statusColor: activeIncidents > 0 ? VGColors.warning : VGColors.textSecondary,
            ),
            MetricCard(
              title: 'THREAT INDEX',
              value: riskScore.toString(),
              subtitle: 'Medium Risk',
              trend: '+4.2',
              icon: Icons.shield,
              statusColor: VGColors.warning,
            ),
            InkWell(
              onTap: () => context.push(RoutePaths.revenueAnalytics),
              borderRadius: BorderRadius.circular(16),
              child: MetricCard(
                title: 'REVENUE LEAKAGE',
                value: '₹${revenueImpact.abs().toStringAsFixed(0)}',
                subtitle: 'Est. Leakage/mo',
                trend: '-12%',
                icon: Icons.trending_down,
                statusColor: VGColors.danger,
              ),
            ),
          ];

          return CustomScrollView(
            controller: scrollController,
            slivers: [
              // Header
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(24, 32, 24, 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'UTILITY OPERATIONS COMMAND',
                        style: TextStyle(
                          color: VGColors.textPrimary,
                          fontSize: 20, // slightly smaller for 380px width
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1.0,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          Container(
                            width: 8,
                            height: 8,
                            decoration: const BoxDecoration(
                              color: VGColors.success,
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 8),
                          const Text(
                            'Live Telemetry Active',
                            style: TextStyle(
                              color: VGColors.success,
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              // Core Metrics Grid or Horizontal List
              if (isMobile)
                SliverToBoxAdapter(
                  child: SizedBox(
                    height: 130,
                    child: ListView.separated(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      scrollDirection: Axis.horizontal,
                      itemCount: metricCards.length,
                      separatorBuilder: (context, index) => const SizedBox(width: 16),
                      itemBuilder: (context, index) => SizedBox(
                        width: 200, // Compact chip width for mobile
                        child: metricCards[index],
                      ),
                    ),
                  ),
                )
              else
                SliverPadding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  sliver: SliverGrid(
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisSpacing: 16,
                      crossAxisSpacing: 16,
                      childAspectRatio: 1.1,
                    ),
                    delegate: SliverChildListDelegate(metricCards),
                  ),
                ),

              // AI Insight
              const SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.fromLTRB(24, 24, 24, 0),
                  child: AiInsightCard(),
                ),
              ),

              // Alerts List
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(24, 24, 24, 40),
                  child: AlertList(alerts: alerts),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
