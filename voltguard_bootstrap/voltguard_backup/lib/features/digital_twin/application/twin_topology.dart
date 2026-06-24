import 'dart:ui';

import '../../../core/theme/digital_twin_language.dart';
import '../../../core/theme/electricity_flow_language.dart';

// ─────────────────────────────────────────────────────────────────────────────
// Digital Twin — Topology Data Models
//
// Separates static topology (nodes, edges, positions) from runtime state
// (flow state, load, anomaly scores). This separation is critical for:
//   1. Performance — topology rarely changes, state changes every tick.
//   2. Incident Replay — same topology, different state snapshots over time.
//   3. Testability — topology can be mocked independently of live data.
// ─────────────────────────────────────────────────────────────────────────────

/// A node in the grid topology.
class TwinNode {
  const TwinNode({
    required this.id,
    required this.label,
    required this.type,
    required this.position,
    this.metadata = const {},
  });

  final String id;
  final String label;
  final TwinNodeType type;

  /// Position in logical canvas coordinates.
  final Offset position;

  /// Descriptive metadata shown in the info panel (meter ID, capacity, etc.).
  final Map<String, String> metadata;
}

/// A connection (edge) between two nodes in the topology.
class TwinEdge {
  const TwinEdge({
    required this.id,
    required this.sourceId,
    required this.targetId,
    this.isDiversion = false,
    this.diversionTarget,
  });

  final String id;
  final String sourceId;
  final String targetId;

  /// When true, this edge represents a theft diversion branch.
  /// Only rendered when the source node is in [FlowState.theft].
  final bool isDiversion;

  /// For diversion edges, the endpoint coordinates (no real target node).
  final Offset? diversionTarget;
}

/// The complete static grid topology.
class TwinTopology {
  TwinTopology({
    required this.nodes,
    required this.edges,
  }) : nodeMap = {for (final n in nodes) n.id: n};

  final List<TwinNode> nodes;
  final List<TwinEdge> edges;

  /// O(1) node lookup by ID.
  final Map<String, TwinNode> nodeMap;

  /// Canvas bounds enclosing all nodes, with padding.
  Rect get bounds {
    if (nodes.isEmpty) return Rect.zero;
    double minX = double.infinity, minY = double.infinity;
    double maxX = double.negativeInfinity, maxY = double.negativeInfinity;
    for (final n in nodes) {
      if (n.position.dx < minX) minX = n.position.dx;
      if (n.position.dy < minY) minY = n.position.dy;
      if (n.position.dx > maxX) maxX = n.position.dx;
      if (n.position.dy > maxY) maxY = n.position.dy;
    }
    const pad = 80.0;
    return Rect.fromLTRB(minX - pad, minY - pad, maxX + pad, maxY + pad);
  }
}

/// Runtime state for a single node (changes with live data / simulation).
class NodeRuntimeState {
  const NodeRuntimeState({
    this.flowState = FlowState.normal,
    this.loadFactor = 1.0,
    this.anomalyScore = 0.0,
  });

  final FlowState flowState;

  /// Load as fraction of rated capacity (1.0 = 100%, 1.5 = 150% overload).
  final double loadFactor;

  /// Anomaly confidence score (0.0 = clean, 1.0 = confirmed theft).
  final double anomalyScore;

  static const normal = NodeRuntimeState();

  NodeRuntimeState copyWith({
    FlowState? flowState,
    double? loadFactor,
    double? anomalyScore,
  }) =>
      NodeRuntimeState(
        flowState: flowState ?? this.flowState,
        loadFactor: loadFactor ?? this.loadFactor,
        anomalyScore: anomalyScore ?? this.anomalyScore,
      );
}
