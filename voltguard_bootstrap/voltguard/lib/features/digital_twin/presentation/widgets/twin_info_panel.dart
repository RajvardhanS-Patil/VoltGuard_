import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/color_tokens.dart';
import '../../../../core/theme/electricity_flow_language.dart';
import '../../../../core/theme/spacing.dart';
import '../../../../core/theme/typography.dart';
import '../../../../shared/widgets/vg_badge.dart';
import '../../../../shared/widgets/vg_button.dart';
import '../../../../shared/widgets/vg_status_indicator.dart';
import '../../../../shared/widgets/voltguard_card.dart';
import '../../application/twin_providers.dart';
import '../../application/twin_topology.dart';

// ─────────────────────────────────────────────────────────────────────────────
// Digital Twin — Information Panel
//
// A frosted-glass overlay that appears when a node is selected.
// Displays metadata, live telemetry, current status, and an action button
// to launch an investigation if anomalous.
// ─────────────────────────────────────────────────────────────────────────────

class TwinInfoPanel extends ConsumerWidget {
  const TwinInfoPanel({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedNodeId = ref.watch(twinSelectedNodeProvider);
    
    // Animate in/out based on selection
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 250),
      transitionBuilder: (child, animation) {
        return SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(1.0, 0.0), // Slide in from right
            end: Offset.zero,
          ).animate(CurvedAnimation(
            parent: animation, 
            curve: Curves.easeOutCubic,
          )),
          child: FadeTransition(opacity: animation, child: child),
        );
      },
      child: selectedNodeId == null 
          ? const SizedBox.shrink(key: ValueKey('empty')) 
          : _PanelContent(
              key: ValueKey(selectedNodeId), 
              nodeId: selectedNodeId,
            ),
    );
  }
}

class _PanelContent extends ConsumerWidget {
  const _PanelContent({super.key, required this.nodeId});

  final String nodeId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final topology = ref.watch(twinTopologyProvider);
    final nodeStates = ref.watch(twinNodeStatesProvider);
    
    final node = topology.nodeMap[nodeId];
    if (node == null) return const SizedBox.shrink();

    final state = nodeStates[nodeId] ?? NodeRuntimeState.normal;
    final isAnomalous = state.anomalyScore > 0.1 || state.flowState == FlowState.theft;

    return Container(
      width: 320,
      margin: const EdgeInsets.all(VGSpacing.lg),
      child: VoltGuardCard(
        padding: const EdgeInsets.all(VGSpacing.lg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // ── Header ───────────────────────────────────────────────────────
            Row(
              children: [
                VGPulseDot.fromFlowState(state.flowState, size: 10),
                const SizedBox(width: VGSpacing.sm),
                Expanded(
                  child: Text(
                    node.label,
                    style: VGTypography.headingSm.copyWith(
                      color: VGColors.textPrimary,
                    ),
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    ref.read(twinSelectedNodeProvider.notifier).state = null;
                  },
                  child: const Icon(
                    Icons.close_rounded,
                    size: 20,
                    color: VGColors.textTertiary,
                  ),
                ),
              ],
            ),
            
            const SizedBox(height: VGSpacing.md),
            
            // ── Status Badges ────────────────────────────────────────────────
            Row(
              children: [
                VGFlowBadge(state: state.flowState),
                const SizedBox(width: VGSpacing.sm),
                if (isAnomalous)
                  VGBadge(
                    label: 'Score: ${(state.anomalyScore * 100).toInt()}%',
                    color: VGColors.danger,
                  )
                else
                  const VGBadge(
                    label: 'Stable',
                    color: VGColors.success,
                  ),
              ],
            ),

            const SizedBox(height: VGSpacing.lg),

            // ── Metadata Grid ────────────────────────────────────────────────
            if (node.metadata.isNotEmpty) ...[
              Text(
                'PROPERTIES',
                style: VGTypography.micro.copyWith(color: VGColors.textTertiary),
              ),
              const SizedBox(height: VGSpacing.sm),
              ...node.metadata.entries.map((e) => Padding(
                    padding: const EdgeInsets.only(bottom: 6),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          e.key,
                          style: VGTypography.caption.copyWith(
                            color: VGColors.textSecondary,
                          ),
                        ),
                        Text(
                          e.value,
                          style: VGTypography.monoSm.copyWith(
                            color: VGColors.textPrimary,
                          ),
                        ),
                      ],
                    ),
                  )),
              const SizedBox(height: VGSpacing.lg),
            ],

            // ── Live Telemetry (Mock) ────────────────────────────────────────
            Text(
              'LIVE TELEMETRY',
              style: VGTypography.micro.copyWith(color: VGColors.textTertiary),
            ),
            const SizedBox(height: VGSpacing.sm),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Load Factor',
                  style: VGTypography.caption.copyWith(color: VGColors.textSecondary),
                ),
                Text(
                  '${(state.loadFactor * 100).toInt()} %',
                  style: VGTypography.monoMd.copyWith(
                    color: state.loadFactor > 1.2 ? VGColors.danger : VGColors.accent,
                  ),
                ),
              ],
            ),

            const SizedBox(height: VGSpacing.xl),

            // ── Action Buttons ───────────────────────────────────────────────
            if (isAnomalous)
              VGButton(
                label: 'Investigate Node',
                icon: Icons.troubleshoot_rounded,
                tier: VGButtonTier.primary,
                danger: true,
                expanded: true,
                onPressed: () {
                  // TODO: Navigate to incident replay
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Launch investigation for ${node.label}')),
                  );
                },
              )
            else
              VGButton(
                label: 'View History',
                icon: Icons.history_rounded,
                tier: VGButtonTier.secondary,
                expanded: true,
                onPressed: () {},
              ),
          ],
        ),
      ),
    );
  }
}
