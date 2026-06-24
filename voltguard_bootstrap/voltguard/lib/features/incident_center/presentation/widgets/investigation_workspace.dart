import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../../core/cloud/cloud_functions_service.dart';
import '../../../../core/routing/route_paths.dart';
import '../../../../core/theme/color_tokens.dart';
import '../../../ai_advisor/domain/ai_advisor_report.dart';
import '../../../ai_advisor/presentation/widgets/ai_advisor_report_card.dart';
import '../../../auif/application/auif_engine.dart';
import '../../../incidents/data/models/incident.dart';
import '../../application/incident_center_state.dart';

class InvestigationWorkspace extends ConsumerStatefulWidget {
  const InvestigationWorkspace({super.key});

  @override
  ConsumerState<InvestigationWorkspace> createState() => _InvestigationWorkspaceState();
}

class _InvestigationWorkspaceState extends ConsumerState<InvestigationWorkspace> {
  Future<AiAdvisorReport>? _aiReportFuture;
  String? _lastIncidentId;

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(incidentCenterNotifierProvider);
    final incidents = ref.watch(filteredIncidentsProvider('sector_7g'));
    
    Incident? incident;
    if (state.selectedIncidentId != null) {
      final list = incidents.value;
      if (list != null) {
        try {
          incident = list.firstWhere((i) => i.id == state.selectedIncidentId);
        } catch (_) {}
      }
    }

    if (incident == null) {
      return const Center(
        child: Text(
          'Select an incident from the list to begin investigation.',
          style: TextStyle(color: VGColors.textTertiary),
        ),
      );
    }

    if (incident.id != _lastIncidentId) {
      _lastIncidentId = incident.id;
      _aiReportFuture = null; // reset when changing incidents
    }

    final priority = ref.watch(auifPriorityIndexProvider(incident.id));

    return SingleChildScrollView(
      padding: const EdgeInsets.all(32.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'INCIDENT / ${incident.id.toUpperCase()}',
                      style: const TextStyle(
                        color: VGColors.textSecondary,
                        fontSize: 12,
                        letterSpacing: 2.0,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      incident.title,
                      style: const TextStyle(
                        color: VGColors.textPrimary,
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: VGColors.danger.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(4),
                        border: Border.all(color: VGColors.danger.withValues(alpha: 0.3)),
                      ),
                      child: Text(
                        'AUIF PRIORITY: ${priority.priorityScore} / ${priority.queueStatus}',
                        style: const TextStyle(color: VGColors.danger, fontSize: 10, fontWeight: FontWeight.bold),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Detected ${DateFormat('MMM dd, yyyy - HH:mm:ss').format(incident.timestamp)}',
                      style: const TextStyle(color: VGColors.textTertiary, fontSize: 14),
                    ),
                  ],
                ),
              ),
              _buildLargeStatusBadge(incident.status),
            ],
          ),
          
          const SizedBox(height: 40),

          // Incident Summary
          const Text(
            'SUMMARY',
            style: TextStyle(
              color: VGColors.textSecondary,
              fontSize: 12,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.0,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            incident.description.isEmpty ? 'No description provided.' : incident.description,
            style: const TextStyle(color: VGColors.textPrimary, fontSize: 16, height: 1.5),
          ),
          
          const SizedBox(height: 40),

          // AI Intelligence Report (if fetched)
          if (_aiReportFuture != null) ...[
            FutureBuilder<AiAdvisorReport>(
              future: _aiReportFuture,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                } else if (snapshot.hasError) {
                  return Text('Error generating AI report: \${snapshot.error}', style: const TextStyle(color: VGColors.danger));
                } else if (snapshot.hasData) {
                  return Column(
                    children: [
                      AiAdvisorReportCard(report: snapshot.data!),
                      const SizedBox(height: 40),
                    ],
                  );
                }
                return const SizedBox();
              },
            ),
          ],

          // Quick Actions
          const Text(
            'QUICK ACTIONS',
            style: TextStyle(
              color: VGColors.textSecondary,
              fontSize: 12,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.0,
            ),
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              _buildActionButton(
                context,
                icon: Icons.analytics,
                label: 'View Intelligence',
                color: VGColors.primary,
                onPressed: () {
                  context.push('\${RoutePaths.houseDetail}/\${incident!.nodeId}');
                },
              ),
              _buildActionButton(
                context,
                icon: Icons.replay,
                label: 'Open Replay',
                color: VGColors.accent,
                onPressed: () {
                  context.push('\${RoutePaths.incidentReplay}/\${incident!.id}');
                },
              ),
              _buildActionButton(
                context,
                icon: Icons.auto_awesome,
                label: 'Generate AI Summary',
                color: VGColors.textPrimary,
                isOutlined: true,
                onPressed: () {
                  setState(() {
                    _aiReportFuture = ref.read(cloudFunctionsServiceProvider).generateAiSummary(incident!.id);
                  });
                },
              ),
              _buildActionButton(
                context,
                icon: Icons.person_add,
                label: 'Assign Investigation',
                color: VGColors.textPrimary,
                isOutlined: true,
                onPressed: () {},
              ),
              _buildActionButton(
                context,
                icon: Icons.check_circle,
                label: 'Mark Resolved',
                color: VGColors.success,
                onPressed: () {},
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildLargeStatusBadge(String status) {
    Color color;
    switch (status) {
      case 'open':
        color = VGColors.danger;
        break;
      case 'investigating':
        color = VGColors.warning;
        break;
      case 'resolved':
        color = VGColors.success;
        break;
      default:
        color = VGColors.textDisabled;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: color.withValues(alpha: 0.5)),
      ),
      child: Text(
        status.toUpperCase(),
        style: TextStyle(color: color, fontSize: 14, fontWeight: FontWeight.bold, letterSpacing: 1.0),
      ),
    );
  }

  Widget _buildActionButton(
    BuildContext context, {
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onPressed,
    bool isOutlined = false,
  }) {
    if (isOutlined) {
      return OutlinedButton.icon(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          foregroundColor: color,
          side: BorderSide(color: color.withValues(alpha: 0.5)),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        ),
        icon: Icon(icon, size: 18),
        label: Text(label),
      );
    }
    
    return ElevatedButton.icon(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        foregroundColor: color == VGColors.textPrimary ? VGColors.surface0 : Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      ),
      icon: Icon(icon, size: 18),
      label: Text(label),
    );
  }
}
