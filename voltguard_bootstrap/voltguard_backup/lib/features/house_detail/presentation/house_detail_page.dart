import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/color_tokens.dart';
import '../../digital_twin/application/twin_providers.dart';
import '../../digital_twin/application/twin_topology.dart';
import 'widgets/action_panel.dart';
import 'widgets/historical_charts.dart';
import 'widgets/house_info_section.dart';
import 'widgets/revenue_impact_card.dart';
import 'widgets/risk_analysis_card.dart';
import 'widgets/telemetry_grid.dart';

class HouseDetailPage extends ConsumerWidget {
  const HouseDetailPage({super.key, required this.nodeId});

  final String nodeId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // 1. Fetch Topology Node Data
    final topology = ref.watch(twinTopologyProvider);
    final TwinNode? node = topology.nodes.cast<TwinNode?>().firstWhere(
          (n) => n?.id == nodeId,
          orElse: () => null,
        );

    // 2. Fetch Live State
    // In production, this would be wired directly to liveTelemetryProvider
    final states = ref.watch(twinNodeStatesProvider);
    final NodeRuntimeState? state = states[nodeId];

    if (node == null || state == null) {
      return Scaffold(
        backgroundColor: VGColors.canvas,
        appBar: AppBar(
          backgroundColor: VGColors.surface0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => context.pop(),
          ),
          title: const Text('Node Not Found'),
        ),
        body: const Center(child: Text('Invalid Node ID', style: TextStyle(color: VGColors.textPrimary))),
      );
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        final isMobile = constraints.maxWidth < 1024;

        if (isMobile) {
          return DefaultTabController(
            length: 4,
            child: Scaffold(
              backgroundColor: VGColors.canvas,
              appBar: AppBar(
                backgroundColor: VGColors.surface0,
                elevation: 0,
                leading: IconButton(
                  icon: const Icon(Icons.arrow_back, color: VGColors.textPrimary),
                  onPressed: () => context.pop(),
                ),
                title: Text(
                  'INTELLIGENCE / \${node.label.toUpperCase()}',
                  style: const TextStyle(
                    color: VGColors.textSecondary,
                    fontSize: 14,
                    letterSpacing: 2.0,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                actions: [
                  IconButton(
                    icon: const Icon(Icons.more_vert, color: VGColors.textPrimary),
                    onPressed: () {},
                  ),
                ],
                bottom: const TabBar(
                  indicatorColor: VGColors.primary,
                  labelColor: VGColors.primary,
                  unselectedLabelColor: VGColors.textSecondary,
                  isScrollable: true,
                  tabs: [
                    Tab(text: 'OVERVIEW'),
                    Tab(text: 'RISK'),
                    Tab(text: 'REVENUE'),
                    Tab(text: 'ACTIONS'),
                  ],
                ),
              ),
              body: TabBarView(
                children: [
                  // OVERVIEW
                  SingleChildScrollView(
                    padding: const EdgeInsets.all(24.0),
                    child: Column(
                      children: [
                        HouseInfoSection(node: node, state: state),
                        const SizedBox(height: 24),
                        TelemetryGrid(state: state),
                        const SizedBox(height: 24),
                        const HistoricalCharts(),
                      ],
                    ),
                  ),
                  // RISK
                  SingleChildScrollView(
                    padding: const EdgeInsets.all(24.0),
                    child: RiskAnalysisCard(state: state),
                  ),
                  // REVENUE
                  const SingleChildScrollView(
                    padding: EdgeInsets.all(24.0),
                    child: RevenueImpactCard(),
                  ),
                  // ACTIONS
                  SingleChildScrollView(
                    padding: const EdgeInsets.all(24.0),
                    child: ActionPanel(nodeId: nodeId),
                  ),
                ],
              ),
            ),
          );
        }

        // Desktop Layout
        return Scaffold(
          backgroundColor: VGColors.canvas,
          appBar: AppBar(
            backgroundColor: VGColors.surface0,
            elevation: 0,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back, color: VGColors.textPrimary),
              onPressed: () => context.pop(),
            ),
            title: Text(
              'INTELLIGENCE / \${node.label.toUpperCase()}',
              style: const TextStyle(
                color: VGColors.textSecondary,
                fontSize: 14,
                letterSpacing: 2.0,
                fontWeight: FontWeight.bold,
              ),
            ),
            actions: [
              IconButton(
                icon: const Icon(Icons.more_vert, color: VGColors.textPrimary),
                onPressed: () {},
              ),
            ],
          ),
          body: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Left Column (Information & Telemetry)
                  Expanded(
                    flex: 4,
                    child: Column(
                      children: [
                        HouseInfoSection(node: node, state: state),
                        const SizedBox(height: 24),
                        // Provide dynamic telemetry mapped from live state
                        TelemetryGrid(state: state), 
                        const SizedBox(height: 24),
                        ActionPanel(nodeId: nodeId),
                      ],
                    ),
                  ),
                  const SizedBox(width: 24),
                  // Right Column (Analysis & Charts)
                  Expanded(
                    flex: 6,
                    child: Column(
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(child: RiskAnalysisCard(state: state)),
                            const SizedBox(width: 24),
                            const Expanded(child: RevenueImpactCard()),
                          ],
                        ),
                        const SizedBox(height: 24),
                        const HistoricalCharts(),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
