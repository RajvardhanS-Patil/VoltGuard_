import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../application/twin_providers.dart';
import '../application/twin_topology.dart';
import 'widgets/node_info_panel.dart';
import 'widgets/simulation_controls.dart';
import 'widgets/topology_canvas.dart';

class DigitalTwinPage extends ConsumerWidget {
  const DigitalTwinPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final topology = ref.watch(twinTopologyProvider);
    final states = ref.watch(twinNodeStatesProvider);
    final selectedNodeId = ref.watch(twinSelectedNodeProvider);
    final statesNotifier = ref.read(twinNodeStatesProvider.notifier);

    return Scaffold(
      body: Stack(
        children: [
          // 1. The Interactive Grid
          TopologyCanvas(
            topology: topology,
            states: states,
            selectedNodeId: selectedNodeId,
            onNodeSelected: (nodeId) {
              ref.read(twinSelectedNodeProvider.notifier).state = nodeId;
            },
          ),

          // 2. Info Panel Overlay
          if (selectedNodeId != null && topology.nodeMap.containsKey(selectedNodeId))
            Positioned(
              top: 16,
              right: 16,
              child: NodeInfoPanel(
                node: topology.nodeMap[selectedNodeId]!,
                state: states[selectedNodeId] ?? NodeRuntimeState.normal,
                onClose: () {
                  ref.read(twinSelectedNodeProvider.notifier).state = null;
                },
              ),
            ),

          // 3. Simulation Controls Overlay
          Positioned(
            bottom: 32,
            left: 0,
            right: 0,
            child: Center(
              child: SimulationControls(
                isSimulating: statesNotifier.isSimulating,
                currentStep: statesNotifier.currentStep,
                onToggleSimulation: () {
                  statesNotifier.toggleSimulation();
                  // Force a rebuild to update the icon
                  ref.invalidate(twinNodeStatesProvider); 
                },
                onNextStep: () {
                  statesNotifier.jumpToScenario(statesNotifier.currentStep + 1);
                },
                onPrevStep: () {
                  // +5 is equivalent to -1 modulo 6
                  statesNotifier.jumpToScenario(statesNotifier.currentStep + 5); 
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
