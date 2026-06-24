import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/electricity_flow_language.dart';
import '../../digital_twin/application/twin_topology.dart';

class ReplayFrame {
  const ReplayFrame({
    required this.timestamp,
    required this.states,
    required this.phaseName,
    required this.riskScore,
    required this.revenueImpact,
    required this.aiNotes,
  });

  final DateTime timestamp;
  final Map<String, NodeRuntimeState> states;
  final String phaseName;
  final double riskScore;
  final double revenueImpact;
  final String aiNotes;
}

class ReplayState {
  const ReplayState({
    required this.frames,
    this.currentIndex = 0,
    this.isPlaying = false,
  });

  final List<ReplayFrame> frames;
  final int currentIndex;
  final bool isPlaying;

  ReplayFrame get currentFrame => frames[currentIndex];

  ReplayState copyWith({
    int? currentIndex,
    bool? isPlaying,
  }) {
    return ReplayState(
      frames: frames,
      currentIndex: currentIndex ?? this.currentIndex,
      isPlaying: isPlaying ?? this.isPlaying,
    );
  }
}

class ReplayController extends StateNotifier<ReplayState> {
  ReplayController(String incidentId) : super(_createMockTimeline(incidentId));

  Timer? _playbackTimer;

  void play() {
    if (state.isPlaying) return;
    
    // If at the end, restart
    if (state.currentIndex >= state.frames.length - 1) {
      state = state.copyWith(currentIndex: 0, isPlaying: true);
    } else {
      state = state.copyWith(isPlaying: true);
    }

    _playbackTimer = Timer.periodic(const Duration(seconds: 3), (_) {
      if (state.currentIndex < state.frames.length - 1) {
        state = state.copyWith(currentIndex: state.currentIndex + 1);
      } else {
        pause(); // Auto-pause at the end
      }
    });
  }

  void pause() {
    _playbackTimer?.cancel();
    state = state.copyWith(isPlaying: false);
  }

  void skipForward() {
    pause();
    if (state.currentIndex < state.frames.length - 1) {
      state = state.copyWith(currentIndex: state.currentIndex + 1);
    }
  }

  void skipBackward() {
    pause();
    if (state.currentIndex > 0) {
      state = state.copyWith(currentIndex: state.currentIndex - 1);
    }
  }

  void scrubTo(int index) {
    if (index >= 0 && index < state.frames.length) {
      state = state.copyWith(currentIndex: index);
    }
  }

  @override
  void dispose() {
    _playbackTimer?.cancel();
    super.dispose();
  }

  // Generate a realistic mock timeline showing the evolution of theft on House E
  static ReplayState _createMockTimeline(String incidentId) {
    final baseTime = DateTime.now().subtract(const Duration(hours: 12));
    
    // Helper to generate base healthy grid
    Map<String, NodeRuntimeState> generateBaseGrid(FlowState houseEState, double houseELoad, double houseEAnomaly) {
      return {
        'sub_main': const NodeRuntimeState(flowState: FlowState.highConsumption, loadFactor: 0.8),
        'trans_1': const NodeRuntimeState(flowState: FlowState.highConsumption, loadFactor: 0.85),
        'trans_2': const NodeRuntimeState(flowState: FlowState.normal, loadFactor: 0.4),
        'house_a': const NodeRuntimeState(flowState: FlowState.normal, loadFactor: 0.4),
        'house_b': const NodeRuntimeState(flowState: FlowState.highConsumption, loadFactor: 0.9),
        'house_c': const NodeRuntimeState(flowState: FlowState.normal, loadFactor: 0.3),
        'house_d': const NodeRuntimeState(flowState: FlowState.offline, loadFactor: 0.0),
        'house_e': NodeRuntimeState(flowState: houseEState, loadFactor: houseELoad, anomalyScore: houseEAnomaly),
      };
    }

    return ReplayState(
      frames: [
        ReplayFrame(
          timestamp: baseTime,
          phaseName: 'Event Start',
          riskScore: 5.0,
          revenueImpact: 0.0,
          aiNotes: 'Normal grid operation. No anomalies detected.',
          states: generateBaseGrid(FlowState.normal, 0.4, 0.05),
        ),
        ReplayFrame(
          timestamp: baseTime.add(const Duration(hours: 2)),
          phaseName: 'Suspicious Activity',
          riskScore: 42.0,
          revenueImpact: -1.5,
          aiNotes: 'Meter telemetry dropping despite active local ambient temperatures suggesting HVAC use.',
          states: generateBaseGrid(FlowState.suspicious, 0.1, 0.45),
        ),
        ReplayFrame(
          timestamp: baseTime.add(const Duration(hours: 4)),
          phaseName: 'Risk Escalation',
          riskScore: 78.5,
          revenueImpact: -5.2,
          aiNotes: 'Substation load mismatch detected. Meter E reporting 0kW while line load remains high.',
          states: generateBaseGrid(FlowState.suspicious, 0.0, 0.78),
        ),
        ReplayFrame(
          timestamp: baseTime.add(const Duration(hours: 6)),
          phaseName: 'Theft Detection',
          riskScore: 94.2,
          revenueImpact: -18.4,
          aiNotes: 'Theft Fingerprint matched: Meter Bypass (Phase 2). Diversion branch confirmed.',
          states: generateBaseGrid(FlowState.theft, 0.0, 0.94),
        ),
        ReplayFrame(
          timestamp: baseTime.add(const Duration(hours: 7)),
          phaseName: 'Alert Generation',
          riskScore: 96.0,
          revenueImpact: -24.5,
          aiNotes: 'Critical alert dispatched to command center. Operator review required.',
          states: generateBaseGrid(FlowState.theft, 0.0, 0.96),
        ),
      ],
    );
  }
}

final replayControllerProvider = StateNotifierProvider.family<ReplayController, ReplayState, String>((ref, incidentId) {
  return ReplayController(incidentId);
});
