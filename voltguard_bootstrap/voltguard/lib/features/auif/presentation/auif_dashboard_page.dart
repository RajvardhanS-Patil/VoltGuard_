import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/color_tokens.dart';
import 'widgets/auif_engine_cards.dart';

class AuifDashboardPage extends StatelessWidget {
  const AuifDashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    // For demonstration, we'll view the AUIF context for Node E.
    const String contextId = 'node_e';

    return Scaffold(
      backgroundColor: VGColors.canvas,
      appBar: AppBar(
        backgroundColor: VGColors.surface0,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: VGColors.textPrimary),
          onPressed: () => context.pop(),
        ),
        title: const Row(
          children: [
            Icon(Icons.memory, color: VGColors.primary),
            SizedBox(width: 12),
            Text(
              'AUIF MASTER DASHBOARD',
              style: TextStyle(
                color: VGColors.textSecondary,
                fontSize: 14,
                letterSpacing: 2.0,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        actions: [
          Container(
            alignment: Alignment.center,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: const Text('GLOBAL CONTEXT: NODE_E / ZONE C', style: TextStyle(color: VGColors.textTertiary, fontSize: 12)),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(32.0),
        child: LayoutBuilder(
          builder: (context, constraints) {
            final isDesktop = constraints.maxWidth > 1000;

            if (isDesktop) {
              return Column(
                children: [
                  const Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(child: PriorityIndexCard(incidentId: contextId)),
                      SizedBox(width: 24),
                      Expanded(child: RiskEvolutionCard(targetId: contextId)),
                    ],
                  ),
                  const SizedBox(height: 24),
                  const Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(flex: 4, child: FingerprintEngineCard(nodeId: contextId)),
                      SizedBox(width: 24),
                      Expanded(flex: 6, child: CorrelationEngineCard(colonyId: contextId)),
                    ],
                  ),
                  const SizedBox(height: 24),
                  const RecommendationEngineCard(targetId: contextId),
                ],
              );
            } else {
              return const Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  PriorityIndexCard(incidentId: contextId),
                  SizedBox(height: 24),
                  RiskEvolutionCard(targetId: contextId),
                  SizedBox(height: 24),
                  FingerprintEngineCard(nodeId: contextId),
                  SizedBox(height: 24),
                  CorrelationEngineCard(colonyId: contextId),
                  SizedBox(height: 24),
                  RecommendationEngineCard(targetId: contextId),
                ],
              );
            }
          },
        ),
      ),
    );
  }
}
