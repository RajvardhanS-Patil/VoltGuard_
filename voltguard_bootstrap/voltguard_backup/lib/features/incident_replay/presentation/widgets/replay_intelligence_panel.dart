import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../core/cloud/cloud_functions_service.dart';
import '../../../../core/theme/color_tokens.dart';
import '../../../ai_advisor/presentation/widgets/ai_advisor_report_card.dart';
import '../../application/replay_controller.dart';

class ReplayIntelligencePanel extends ConsumerStatefulWidget {
  const ReplayIntelligencePanel({
    super.key,
    required this.frame,
    required this.totalFrames,
    required this.incidentId,
  });

  final ReplayFrame frame;
  final int totalFrames;
  final String incidentId;

  @override
  ConsumerState<ReplayIntelligencePanel> createState() => _ReplayIntelligencePanelState();
}

class _ReplayIntelligencePanelState extends ConsumerState<ReplayIntelligencePanel> {
  bool _isGeneratingAi = false;

  Future<void> _generateDeepAnalysis() async {
    setState(() => _isGeneratingAi = true);
    try {
      final cloud = ref.read(cloudFunctionsServiceProvider);
      final report = await cloud.generateAiSummary(widget.incidentId);
      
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
      width: 340,
      decoration: BoxDecoration(
        color: VGColors.surface0.withValues(alpha: 0.9),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: VGColors.borderSubtle),
        boxShadow: const [
          BoxShadow(
            color: Colors.black45,
            blurRadius: 20,
            offset: Offset(0, 8),
          )
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Header
          Container(
            padding: const EdgeInsets.all(20),
            decoration: const BoxDecoration(
              border: Border(bottom: BorderSide(color: VGColors.borderSubtle)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(Icons.analytics, color: VGColors.primary, size: 20),
                    const SizedBox(width: 8),
                    Text(
                      'REPLAY INTELLIGENCE',
                      style: TextStyle(
                        color: VGColors.textSecondary,
                        fontSize: 12,
                        letterSpacing: 1.5,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  widget.frame.phaseName,
                  style: const TextStyle(
                    color: VGColors.textPrimary,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  DateFormat('MMM dd, yyyy - HH:mm:ss').format(widget.frame.timestamp),
                  style: const TextStyle(color: VGColors.textTertiary, fontSize: 13),
                ),
              ],
            ),
          ),

          // Live Telemetry
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildMetricRow('Risk Score', '${widget.frame.riskScore.toStringAsFixed(1)} / 100', 
                    widget.frame.riskScore > 75 ? VGColors.danger : VGColors.warning),
                const SizedBox(height: 16),
                _buildMetricRow('Revenue Impact', '₹${widget.frame.revenueImpact.abs().toStringAsFixed(2)}', 
                    widget.frame.revenueImpact < -10 ? VGColors.danger : VGColors.warning),
                const SizedBox(height: 24),
                const Text(
                  'AI NOTES',
                  style: TextStyle(
                    color: VGColors.textSecondary,
                    fontSize: 11,
                    letterSpacing: 1.0,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  widget.frame.aiNotes,
                  style: const TextStyle(
                    color: VGColors.textPrimary,
                    fontSize: 14,
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: _isGeneratingAi ? null : _generateDeepAnalysis,
                    style: OutlinedButton.styleFrom(
                      foregroundColor: VGColors.primary,
                      side: const BorderSide(color: VGColors.primary),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                    icon: _isGeneratingAi 
                        ? const SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2))
                        : const Icon(Icons.auto_awesome),
                    label: Text(_isGeneratingAi ? 'Generating...' : 'Generate Deep Analysis'),
                  ),
                ),
              ],
            ),
          ),

          // Statistics Footer
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: VGColors.surface1,
              borderRadius: const BorderRadius.vertical(bottom: Radius.circular(16)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'EVENT STATISTICS',
                  style: TextStyle(
                    color: VGColors.textSecondary,
                    fontSize: 11,
                    letterSpacing: 1.0,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildStatCol('Duration', '7h 12m'),
                    _buildStatCol('Peak Risk', '96.0'),
                    _buildStatCol('Alerts', '3'),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMetricRow(String label, String value, Color valueColor) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: const TextStyle(color: VGColors.textSecondary, fontSize: 14)),
        Text(value, style: TextStyle(color: valueColor, fontSize: 16, fontWeight: FontWeight.bold)),
      ],
    );
  }

  Widget _buildStatCol(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(color: VGColors.textTertiary, fontSize: 11)),
        const SizedBox(height: 4),
        Text(value, style: const TextStyle(color: VGColors.textPrimary, fontSize: 14, fontWeight: FontWeight.w600)),
      ],
    );
  }
}
