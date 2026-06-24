import 'package:flutter/material.dart';

import '../../../../core/theme/color_tokens.dart';

class ReplayTimelineControls extends StatelessWidget {
  const ReplayTimelineControls({
    super.key,
    required this.isPlaying,
    required this.currentIndex,
    required this.totalFrames,
    required this.onPlay,
    required this.onPause,
    required this.onSkipForward,
    required this.onSkipBackward,
    required this.onScrub,
  });

  final bool isPlaying;
  final int currentIndex;
  final int totalFrames;
  final VoidCallback onPlay;
  final VoidCallback onPause;
  final VoidCallback onSkipForward;
  final VoidCallback onSkipBackward;
  final ValueChanged<int> onScrub;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(24),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      decoration: BoxDecoration(
        color: VGColors.surface1.withValues(alpha: 0.9),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: VGColors.borderSubtle),
        boxShadow: const [
          BoxShadow(
            color: Colors.black45,
            blurRadius: 16,
            offset: Offset(0, 4),
          )
        ],
      ),
      child: Row(
        children: [
          // Playback Controls
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconButton(
                icon: const Icon(Icons.skip_previous),
                color: currentIndex > 0 ? VGColors.textPrimary : VGColors.textDisabled,
                onPressed: currentIndex > 0 ? onSkipBackward : null,
              ),
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 8),
                decoration: const BoxDecoration(
                  color: VGColors.primary,
                  shape: BoxShape.circle,
                ),
                child: IconButton(
                  icon: Icon(isPlaying ? Icons.pause : Icons.play_arrow),
                  color: VGColors.textPrimary,
                  onPressed: isPlaying ? onPause : onPlay,
                ),
              ),
              IconButton(
                icon: const Icon(Icons.skip_next),
                color: currentIndex < totalFrames - 1 ? VGColors.textPrimary : VGColors.textDisabled,
                onPressed: currentIndex < totalFrames - 1 ? onSkipForward : null,
              ),
            ],
          ),
          const SizedBox(width: 24),
          
          // Scrubber
          Expanded(
            child: SliderTheme(
              data: SliderThemeData(
                activeTrackColor: VGColors.primary,
                inactiveTrackColor: VGColors.surface3,
                thumbColor: VGColors.primary,
                overlayColor: VGColors.primary.withValues(alpha: 0.2),
                trackHeight: 4,
                tickMarkShape: const RoundSliderTickMarkShape(tickMarkRadius: 3),
                activeTickMarkColor: VGColors.surface1,
                inactiveTickMarkColor: VGColors.borderStrong,
              ),
              child: Slider(
                value: currentIndex.toDouble(),
                min: 0,
                max: (totalFrames - 1).toDouble(),
                divisions: totalFrames > 1 ? totalFrames - 1 : 1,
                onChanged: (value) => onScrub(value.toInt()),
              ),
            ),
          ),
          
          const SizedBox(width: 24),
          Text(
            'FRAME \${currentIndex + 1} / \$totalFrames',
            style: const TextStyle(
              color: VGColors.textSecondary,
              fontFamily: 'monospace',
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }
}
