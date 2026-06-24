import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/color_tokens.dart';
import '../../../incidents/data/models/incident.dart';
import '../../application/incident_center_state.dart';
import 'investigation_workspace.dart';

class IncidentListPanel extends ConsumerWidget {
  const IncidentListPanel({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(incidentCenterNotifierProvider);
    final notifier = ref.read(incidentCenterNotifierProvider.notifier);
    final incidents = ref.watch(filteredIncidentsProvider('sector_7g'));

    return Container(
      decoration: const BoxDecoration(
        border: Border(
          right: BorderSide(color: VGColors.borderSubtle),
        ),
      ),
      child: Column(
        children: [
          // Search and Filter Header
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                TextField(
                  onChanged: notifier.updateSearchQuery,
                  style: const TextStyle(color: VGColors.textPrimary),
                  decoration: InputDecoration(
                    hintText: 'Search ID, Node, or Type...',
                    hintStyle: const TextStyle(color: VGColors.textDisabled),
                    prefixIcon: const Icon(Icons.search, color: VGColors.textSecondary),
                    filled: true,
                    fillColor: VGColors.surface2,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide.none,
                    ),
                    contentPadding: const EdgeInsets.symmetric(vertical: 0),
                  ),
                ),
                const SizedBox(height: 12),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      'All', 'Open', 'Investigating', 'Resolved', 'Critical', 'Theft', 'Suspicious'
                    ].map((filter) {
                      final isSelected = state.activeFilter == filter;
                      return Padding(
                        padding: const EdgeInsets.only(right: 8.0),
                        child: ChoiceChip(
                          label: Text(filter),
                          selected: isSelected,
                          onSelected: (_) => notifier.updateFilter(filter),
                          backgroundColor: VGColors.surface1,
                          selectedColor: VGColors.primaryMuted,
                          labelStyle: TextStyle(
                            color: isSelected ? VGColors.primary : VGColors.textSecondary,
                            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                            side: BorderSide(
                              color: isSelected ? VGColors.primary : VGColors.borderSubtle,
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ],
            ),
          ),
          const Divider(height: 1, color: VGColors.borderSubtle),
          
          // List View
          Expanded(
            child: incidents.when(
              data: (data) {
                if (data.isEmpty) {
                  return const Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.search_off, color: VGColors.textDisabled, size: 48),
                        SizedBox(height: 16),
                        Text('No incidents match the current filters.', style: TextStyle(color: VGColors.textSecondary)),
                      ],
                    ),
                  );
                }
                return ListView.separated(
                  itemCount: data.length,
                  separatorBuilder: (context, index) => const Divider(height: 1, color: VGColors.borderSubtle),
                  itemBuilder: (context, index) {
                    final inc = data[index];
                    final isSelected = inc.id == state.selectedIncidentId;
                    
                    return InkWell(
                      onTap: () {
                        notifier.selectIncident(inc.id);
                        final isMobile = MediaQuery.of(context).size.width < 768;
                        if (isMobile) {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (context) => Scaffold(
                                backgroundColor: VGColors.canvas,
                                appBar: AppBar(
                                  backgroundColor: VGColors.surface0,
                                  title: const Text('INCIDENT DETAIL', style: TextStyle(color: VGColors.textSecondary, fontSize: 14, letterSpacing: 2.0, fontWeight: FontWeight.bold)),
                                  leading: IconButton(
                                    icon: const Icon(Icons.arrow_back, color: VGColors.textPrimary),
                                    onPressed: () => Navigator.of(context).pop(),
                                  ),
                                ),
                                body: InvestigationWorkspace(),
                              ),
                            ),
                          );
                        }
                      },
                      child: Container(
                        padding: const EdgeInsets.all(16),
                        color: isSelected ? VGColors.surfaceHover : Colors.transparent,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  inc.id.toUpperCase(),
                                  style: const TextStyle(
                                    color: VGColors.textPrimary,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                _buildStatusBadge(inc.status),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Text(
                              inc.title,
                              style: const TextStyle(color: VGColors.textSecondary, fontSize: 13),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 12),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Node: \${inc.nodeId.toUpperCase()}',
                                  style: const TextStyle(color: VGColors.textTertiary, fontSize: 12),
                                ),
                                Text(
                                  DateFormat('MMM dd, HH:mm').format(inc.timestamp),
                                  style: const TextStyle(color: VGColors.textTertiary, fontSize: 12),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                );
              },
              loading: () => const Center(child: CircularProgressIndicator(color: VGColors.primary)),
              error: (err, stack) => Center(
                child: Text('Error loading incidents: $err', style: const TextStyle(color: VGColors.danger)),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatusBadge(String status) {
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
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: color.withValues(alpha: 0.5)),
      ),
      child: Text(
        status.toUpperCase(),
        style: TextStyle(color: color, fontSize: 10, fontWeight: FontWeight.bold),
      ),
    );
  }
}
