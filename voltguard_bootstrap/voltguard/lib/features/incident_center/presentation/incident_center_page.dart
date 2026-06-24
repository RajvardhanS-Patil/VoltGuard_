import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/color_tokens.dart';
import 'widgets/incident_list_panel.dart';
import 'widgets/incident_statistics_bar.dart';
import 'widgets/investigation_workspace.dart';

class IncidentCenterPage extends StatelessWidget {
  const IncidentCenterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: VGColors.canvas,
      appBar: AppBar(
        backgroundColor: VGColors.surface0,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: VGColors.textPrimary),
          onPressed: () => context.pop(),
        ),
        title: const Text(
          'INCIDENT CENTER',
          style: TextStyle(
            color: VGColors.textSecondary,
            fontSize: 14,
            letterSpacing: 2.0,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh, color: VGColors.textPrimary),
            onPressed: () {},
          ),
          const SizedBox(width: 16),
        ],
      ),
      body: Column(
        children: [
          // Top Statistics Bar
          const IncidentStatisticsBar(),
          
          // Main Content Area (Master-Detail layout)
          Expanded(
            child: LayoutBuilder(
              builder: (context, constraints) {
                if (constraints.maxWidth >= 768) {
                  // Tablet/Desktop Split View
                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // 40% Left Panel: List & Search
                      const Expanded(
                        flex: 4,
                        child: IncidentListPanel(),
                      ),
                      // 60% Right Panel: Investigation Workspace
                      const Expanded(
                        flex: 6,
                        child: InvestigationWorkspace(),
                      ),
                    ],
                  );
                } else {
                  // Mobile View: Full Screen List
                  return const IncidentListPanel();
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}
