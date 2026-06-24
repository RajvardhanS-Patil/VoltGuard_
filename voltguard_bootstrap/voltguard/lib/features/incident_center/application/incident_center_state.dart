import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../incidents/data/models/incident.dart';
import '../../incidents/data/repositories/incident_repository.dart';
import '../../telemetry/data/models/node_telemetry.dart';
import '../../telemetry/data/repositories/telemetry_repository.dart';

class IncidentCenterState {
  const IncidentCenterState({
    this.searchQuery = '',
    this.activeFilter = 'All',
    this.selectedIncidentId,
  });

  final String searchQuery;
  final String activeFilter; // 'All', 'Open', 'Investigating', 'Resolved', 'Critical', 'Theft', 'Suspicious'
  final String? selectedIncidentId;

  IncidentCenterState copyWith({
    String? searchQuery,
    String? activeFilter,
    String? selectedIncidentId,
    bool clearSelection = false,
  }) {
    return IncidentCenterState(
      searchQuery: searchQuery ?? this.searchQuery,
      activeFilter: activeFilter ?? this.activeFilter,
      selectedIncidentId: clearSelection ? null : (selectedIncidentId ?? this.selectedIncidentId),
    );
  }
}

class IncidentCenterNotifier extends StateNotifier<IncidentCenterState> {
  IncidentCenterNotifier(this.ref) : super(const IncidentCenterState());

  final Ref ref;



  void processTelemetryForIncidents(Map<String, NodeTelemetry> telemetryMap) {
    telemetryMap.forEach((nodeId, telemetry) {
      if (telemetry.theftProbability > 70) {
        if (telemetry.theftProbability >= 80) {
           _createIncidentIfNotExists(nodeId, telemetry);
        }
      }
    });
  }

  Set<String> _reportedNodes = {};

  void _createIncidentIfNotExists(String nodeId, NodeTelemetry telemetry) async {
    if (_reportedNodes.contains(nodeId)) return;
    _reportedNodes.add(nodeId);

    final newIncident = Incident(
      id: 'inc_\${DateTime.now().millisecondsSinceEpoch}',
      colonyId: 'sector_7g',
      nodeId: nodeId,
      title: 'High Theft Probability Detected',
      description: 'Automated alert: Mismatch of \${telemetry.mismatch}A detected.',
      severity: telemetry.theftProbability > 90 ? 'critical' : 'high',
      status: 'open',
      timestamp: DateTime.now(),
      revenueImpact: telemetry.revenueLeakage,
      location: 'VoltGuard Node \${nodeId}',
      investigationRecords: [],
    );

    try {
      await ref.read(incidentRepositoryProvider).addIncident(newIncident);
    } catch (e) {
      // Catch Firestore/RTDB error gracefully
    }
  }

  void updateSearchQuery(String query) {
    state = state.copyWith(searchQuery: query);
  }

  void updateFilter(String filter) {
    state = state.copyWith(activeFilter: filter);
  }

  void selectIncident(String id) {
    state = state.copyWith(selectedIncidentId: id);
  }

  void clearSelection() {
    state = state.copyWith(clearSelection: true);
  }
}

final incidentCenterNotifierProvider = StateNotifierProvider<IncidentCenterNotifier, IncidentCenterState>((ref) {
  final notifier = IncidentCenterNotifier(ref);
  
  ref.listen<AsyncValue<Map<String, NodeTelemetry>>>(
    liveTelemetryProvider('sector_7g'),
    (previous, next) {
      if (next.hasValue && next.value != null) {
        notifier.processTelemetryForIncidents(next.value!);
      }
    },
    fireImmediately: true,
  );
  
  return notifier;
});

/// Computes the filtered list of incidents based on the current state.
final filteredIncidentsProvider = Provider.family<AsyncValue<List<Incident>>, String>((ref, colonyId) {
  final allIncidentsAsync = ref.watch(allIncidentsStreamProvider(colonyId));
  final filterState = ref.watch(incidentCenterNotifierProvider);

  return allIncidentsAsync.whenData((incidents) {
    return incidents.where((inc) {
      // 1. Filter by status/type
      bool matchesFilter = true;
      switch (filterState.activeFilter) {
        case 'Open':
          matchesFilter = inc.status == 'open';
          break;
        case 'Investigating':
          matchesFilter = inc.status == 'investigating';
          break;
        case 'Resolved':
          matchesFilter = inc.status == 'resolved';
          break;
        case 'Critical':
          matchesFilter = inc.severity == 'critical';
          break;
        case 'Theft':
          // Using title/description mapping for 'Theft' in mock data
          matchesFilter = inc.title.toLowerCase().contains('theft');
          break;
        case 'Suspicious':
          matchesFilter = inc.title.toLowerCase().contains('suspicious');
          break;
        case 'All':
        default:
          matchesFilter = true;
      }

      // 2. Filter by search query
      bool matchesSearch = true;
      if (filterState.searchQuery.isNotEmpty) {
        final query = filterState.searchQuery.toLowerCase();
        matchesSearch = inc.id.toLowerCase().contains(query) ||
            inc.nodeId.toLowerCase().contains(query) ||
            inc.title.toLowerCase().contains(query);
      }

      return matchesFilter && matchesSearch;
    }).toList();
  });
});

/// Computes statistics for the Incident Center
final incidentStatsProvider = Provider.family<Map<String, dynamic>, String>((ref, colonyId) {
  final incidentsAsync = ref.watch(allIncidentsStreamProvider(colonyId));
  
  return incidentsAsync.when(
    data: (incidents) {
      int active = 0;
      int critical = 0;
      double revenueAtRisk = 0.0;
      
      for (final inc in incidents) {
        if (inc.status != 'resolved' && inc.status != 'false_positive') {
          active++;
          if (inc.severity == 'critical') critical++;
          
          revenueAtRisk += inc.revenueImpact;
        }
      }

      return {
        'activeIncidents': active,
        'criticalIncidents': critical,
        'revenueAtRisk': revenueAtRisk,
        'avgResolutionTime': '4h 15m', // Mock
      };
    },
    loading: () => {
      'activeIncidents': 0,
      'criticalIncidents': 0,
      'revenueAtRisk': 0.0,
      'avgResolutionTime': '--',
    },
    error: (_, __) => {
      'activeIncidents': 0,
      'criticalIncidents': 0,
      'revenueAtRisk': 0.0,
      'avgResolutionTime': '--',
    },
  );
});
