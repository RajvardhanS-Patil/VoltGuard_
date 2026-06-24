import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:go_router/go_router.dart';

import '../../../../core/cloud/cloud_functions_service.dart';
import '../../../../core/routing/route_paths.dart';
import '../../../../core/theme/color_tokens.dart';
import '../../../ai_advisor/presentation/widgets/ai_advisor_report_card.dart';

class ActionPanel extends ConsumerStatefulWidget {
  const ActionPanel({
    super.key,
    required this.nodeId,
  });

  final String nodeId;

  @override
  ConsumerState<ActionPanel> createState() => _ActionPanelState();
}

class _ActionPanelState extends ConsumerState<ActionPanel> {
  bool _isGeneratingAi = false;

  Future<void> _generateAiSummary() async {
    setState(() => _isGeneratingAi = true);
    try {
      final cloud = ref.read(cloudFunctionsServiceProvider);
      final report = await cloud.generateAiSummary('incident_for_\${widget.nodeId}');
      
      if (mounted) {
        showModalBottomSheet(
          context: context,
          isScrollControlled: true,
          backgroundColor: Colors.transparent,
          builder: (context) => Padding(
            padding: EdgeInsets.only(
              top: MediaQuery.of(context).padding.top + 40,
            ),
            child: SingleChildScrollView(
              child: AiAdvisorReportCard(report: report),
            ),
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: \$e')),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isGeneratingAi = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: VGColors.surface1,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: VGColors.borderSubtle),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text(
            'ACTIONS',
            style: TextStyle(
              color: VGColors.textSecondary,
              fontSize: 12,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.0,
            ),
          ),
          const SizedBox(height: 24),
          ElevatedButton.icon(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: VGColors.danger,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 16),
            ),
            icon: const Icon(Icons.security),
            label: const Text('Open Investigation'),
          ),
          const SizedBox(height: 12),
          OutlinedButton.icon(
            onPressed: _isGeneratingAi ? null : _generateAiSummary,
            style: OutlinedButton.styleFrom(
              foregroundColor: VGColors.primary,
              side: const BorderSide(color: VGColors.primary),
              padding: const EdgeInsets.symmetric(vertical: 16),
            ),
            icon: _isGeneratingAi 
                ? const SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2))
                : const Icon(Icons.auto_awesome),
            label: Text(_isGeneratingAi ? 'Generating...' : 'Generate AI Summary'),
          ),
          const SizedBox(height: 12),
          TextButton.icon(
            onPressed: () {
              context.push('\${RoutePaths.incidentReplay}/inc_\${widget.nodeId}');
            },
            style: TextButton.styleFrom(
              foregroundColor: VGColors.textPrimary,
              padding: const EdgeInsets.symmetric(vertical: 16),
            ),
            icon: const Icon(Icons.replay),
            label: const Text('View Replay'),
          ),
        ],
      ),
    );
  }
}
