import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/electricity_flow_language.dart';
import '../../digital_twin/application/twin_providers.dart';
import '../../digital_twin/application/twin_topology.dart';

enum InterventionAction {
  inspectHouse,
  repairMeter,
  removeIllegalConnection,
  replaceFeederSegment,
  increaseMonitoring,
}

class SimulationResult {
  const SimulationResult({
    required this.simulatedStates,
    required this.riskScoreDelta,
    required this.revenueRecovery,
    required this.healthyNodesDelta,
    required this.incidentReduction,
    required this.confidenceImprovement,
  });

  final Map<String, NodeRuntimeState> simulatedStates;
  final double riskScoreDelta;
  final double revenueRecovery;
  final int healthyNodesDelta;
  final int incidentReduction;
  final double confidenceImprovement;
}

class InterventionSimulatorNotifier extends StateNotifier<SimulationResult?> {
  InterventionSimulatorNotifier(this.ref) : super(null);

  final Ref ref;

  void simulateAction(InterventionAction action, String targetNodeId) {
    // 1. Get base states from live telemetry
    final baseStates = ref.read(twinNodeStatesProvider);
    
    // 2. Clone base states to modify for simulation
    final simulatedStates = Map<String, NodeRuntimeState>.from(baseStates);
    
    final targetState = simulatedStates[targetNodeId];
    if (targetState == null) return;

    double riskDelta = 0;
    double revenueRec = 0;
    int healthyDelta = 0;
    int incidentRed = 0;
    double confImp = 0;

    // Apply simulation logic based on action
    switch (action) {
      case InterventionAction.repairMeter:
        if (targetState.flowState == FlowState.theft || targetState.flowState == FlowState.suspicious) {
          simulatedStates[targetNodeId] = targetState.copyWith(
            flowState: FlowState.normal,
            loadFactor: 0.4, // Return to normal load
            anomalyScore: 0.05,
          );
          riskDelta = -70.0;
          revenueRec = 41500.0;
          healthyDelta = 1;
          incidentRed = 1;
          confImp = 12.0;
        }
        break;
      case InterventionAction.removeIllegalConnection:
        if (targetState.flowState == FlowState.theft) {
          simulatedStates[targetNodeId] = targetState.copyWith(
            flowState: FlowState.normal,
            loadFactor: targetState.loadFactor * 0.2, // Drastic drop in unmetered load
            anomalyScore: 0.0,
          );
          riskDelta = -85.0;
          revenueRec = 82000.0;
          healthyDelta = 2; // Might fix neighboring nodes too
          incidentRed = 2;
          confImp = 18.0;
        }
        break;
      case InterventionAction.inspectHouse:
        // Inspection doesn't fix it, but improves confidence and might slightly lower risk
        riskDelta = -5.0;
        confImp = 25.0;
        break;
      case InterventionAction.increaseMonitoring:
        simulatedStates[targetNodeId] = targetState.copyWith(
          flowState: FlowState.suspicious, // Keeps it suspicious but closely watched
        );
        confImp = 40.0;
        break;
      case InterventionAction.replaceFeederSegment:
        simulatedStates[targetNodeId] = targetState.copyWith(
          flowState: FlowState.normal,
        );
        riskDelta = -20.0;
        revenueRec = 12000.0;
        healthyDelta = 5; // Affects many downstream nodes
        incidentRed = 3;
        confImp = 5.0;
        break;
    }

    state = SimulationResult(
      simulatedStates: simulatedStates,
      riskScoreDelta: riskDelta,
      revenueRecovery: revenueRec,
      healthyNodesDelta: healthyDelta,
      incidentReduction: incidentRed,
      confidenceImprovement: confImp,
    );
  }

  void resetSimulation() {
    state = null;
  }
}

final interventionSimulatorProvider = StateNotifierProvider<InterventionSimulatorNotifier, SimulationResult?>((ref) {
  return InterventionSimulatorNotifier(ref);
});
