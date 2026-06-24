import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/color_tokens.dart';
import '../../digital_twin/application/twin_providers.dart';
import '../../digital_twin/application/twin_topology.dart';
import '../../digital_twin/presentation/widgets/topology_canvas.dart';
import '../application/replay_controller.dart';
import 'widgets/replay_intelligence_panel.dart';
import 'widgets/replay_timeline_controls.dart';

class IncidentReplayPage extends ConsumerWidget {
  const IncidentReplayPage({
    super.key,
    required this.incidentId,
  });

  final String incidentId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final topology = ref.watch(twinTopologyProvider);
    final replayState = ref.watch(replayControllerProvider(incidentId));
    final controller = ref.read(replayControllerProvider(incidentId).notifier);

    return Scaffold(
      backgroundColor: VGColors.canvas,
      body: Stack(
        children: [
          // 1. The Reused Digital Twin Canvas
          // We feed it the topology but override the states with our replay frame
          TopologyCanvas(
            topology: topology,
            states: replayState.currentFrame.states,
            selectedNodeId: 'house_e', // Force focus on the node in question for the demo
            onNodeSelected: (_) {}, // Disable selection changes during replay
          ),

          // 2. Top App Bar overlay
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Container(
              height: 80,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    VGColors.surface0.withValues(alpha: 0.9),
                    VGColors.surface0.withValues(alpha: 0.0),
                  ],
                ),
              ),
              child: SafeArea(
                child: Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back, color: VGColors.textPrimary),
                      onPressed: () => context.pop(),
                    ),
                    const SizedBox(width: 8),
                    const Text(
                      'INCIDENT REPLAY / INC-8492',
                      style: TextStyle(
                        color: VGColors.textSecondary,
                        fontSize: 14,
                        letterSpacing: 2.0,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // 3. Replay Intelligence Panel
          Positioned(
            top: 100,
            right: 24,
            child: ReplayIntelligencePanel(
              frame: replayState.currentFrame,
              totalFrames: replayState.frames.length,
              incidentId: incidentId,
            ),
          ),

          // 4. Timeline Controls
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: SafeArea(
              child: ReplayTimelineControls(
                isPlaying: replayState.isPlaying,
                currentIndex: replayState.currentIndex,
                totalFrames: replayState.frames.length,
                onPlay: controller.play,
                onPause: controller.pause,
                onSkipForward: controller.skipForward,
                onSkipBackward: controller.skipBackward,
                onScrub: controller.scrubTo,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
