import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/color_tokens.dart';
import '../../digital_twin/application/twin_providers.dart';
import '../../digital_twin/application/twin_topology.dart';
import '../../digital_twin/presentation/widgets/topology_canvas.dart';
import '../application/simulator_state.dart';
import 'widgets/simulation_results_panel.dart';
import 'widgets/simulator_controls.dart';

class InterventionSimulatorPage extends ConsumerWidget {
  const InterventionSimulatorPage({
    super.key,
    required this.nodeId,
  });

  final String nodeId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final topology = ref.watch(twinTopologyProvider);
    final baseStates = ref.watch(twinNodeStatesProvider);
    final simulationResult = ref.watch(interventionSimulatorProvider);

    // If simulating, pass the modified states to the Digital Twin. Otherwise, show base states.
    final displayStates = simulationResult?.simulatedStates ?? baseStates;

    return Scaffold(
      backgroundColor: VGColors.canvas,
      appBar: AppBar(
        backgroundColor: VGColors.surface0,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: VGColors.textPrimary),
          onPressed: () {
            ref.read(interventionSimulatorProvider.notifier).resetSimulation();
            context.pop();
          },
        ),
        title: Text(
          'INTERVENTION SIMULATOR / NODE \${nodeId.toUpperCase()}',
          style: const TextStyle(
            color: VGColors.textSecondary,
            fontSize: 14,
            letterSpacing: 2.0,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Row(
        children: [
          // Left: Digital Twin (70%)
          Expanded(
            flex: 7,
            child: Container(
              decoration: const BoxDecoration(
                border: Border(right: BorderSide(color: VGColors.borderSubtle)),
              ),
              child: Stack(
                children: [
                  TopologyCanvas(
                    topology: topology,
                    states: displayStates,
                    selectedNodeId: nodeId,
                    onNodeSelected: (_) {}, // Disable selection changes in simulator
                  ),
                  if (simulationResult != null)
                    Positioned(
                      top: 24,
                      left: 24,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        decoration: BoxDecoration(
                          color: VGColors.success.withValues(alpha: 0.9),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.science, color: Colors.white, size: 16),
                            SizedBox(width: 8),
                            Text(
                              'SIMULATION ACTIVE',
                              style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12),
                            ),
                          ],
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
          
          // Right: Controls & Results (30%)
          Expanded(
            flex: 3,
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(32.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SimulatorControls(nodeId: nodeId),
                  const SizedBox(height: 32),
                  const SimulationResultsPanel(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
