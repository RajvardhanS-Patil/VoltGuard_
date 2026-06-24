import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'demo_topology.dart';
import 'twin_topology.dart';
import '../../telemetry/data/models/node_telemetry.dart';
import '../../telemetry/data/repositories/telemetry_repository.dart';

// ─────────────────────────────────────────────────────────────────────────────
// Digital Twin — Riverpod Providers
//
// Three provider groups:
//   1. Topology — static grid structure (from demo or repository).
//   2. Node states — live flow-state / load / anomaly data.
//   3. Selection — currently selected node for the info panel.
// ─────────────────────────────────────────────────────────────────────────────

// ═══════════════════════════════════════════════════════════════════════════════
// 1. Topology
// ═══════════════════════════════════════════════════════════════════════════════

/// The static grid topology. In production, swap this for a provider that
/// fetches from [TopologyRepository].
final twinTopologyProvider = Provider<TwinTopology>((ref) {
  return DemoTopology.create();
});

// ═══════════════════════════════════════════════════════════════════════════════
// 2. Node Runtime States
// ═══════════════════════════════════════════════════════════════════════════════

/// Manages live node states and runs the demo simulation cycle.


class TwinNodeStatesNotifier
    extends StateNotifier<Map<String, NodeRuntimeState>> {
  TwinNodeStatesNotifier() : super({});

  bool get isSimulating => false;
  int get currentStep => 0;

  void processTelemetry(Map<String, NodeTelemetry> telemetryMap) {
    print('[DEBUG] TwinNodeStatesNotifier: processTelemetry called with ${telemetryMap.length} nodes');
    final newStates = Map<String, NodeRuntimeState>.from(state);
    telemetryMap.forEach((nodeId, telemetry) {
      newStates[nodeId] = telemetry.toRuntimeState();
    });
    state = newStates;
    print('[DEBUG] TwinNodeStatesNotifier: State updates emitted for ${state.length} nodes');
  }

  /// Manually set node states (for external data feeds or testing).
  void updateStates(Map<String, NodeRuntimeState> newStates) {
    state = newStates;
  }

  /// Update a single node's state.
  void updateNode(String nodeId, NodeRuntimeState nodeState) {
    state = {...state, nodeId: nodeState};
  }

  void jumpToScenario(int step) {}
  void toggleSimulation() {}

  @override
  void dispose() {
    super.dispose();
  }
}

final twinNodeStatesProvider = StateNotifierProvider<
    TwinNodeStatesNotifier, Map<String, NodeRuntimeState>>((ref) {
  final notifier = TwinNodeStatesNotifier();
  
  ref.listen<AsyncValue<Map<String, NodeTelemetry>>>(
    liveTelemetryProvider('sector_7g'),
    (previous, next) {
      if (next.hasValue && next.value != null) {
        notifier.processTelemetry(next.value!);
      }
    },
    fireImmediately: true,
  );
  
  return notifier;
});

// ═══════════════════════════════════════════════════════════════════════════════
// 3. Selection State
// ═══════════════════════════════════════════════════════════════════════════════

/// Currently selected node ID (null = nothing selected).
final twinSelectedNodeProvider = StateProvider<String?>((ref) => null);
