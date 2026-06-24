import 'dart:ui';

import '../../../core/theme/digital_twin_language.dart';
import '../../../core/theme/electricity_flow_language.dart';
import 'twin_topology.dart';

// ─────────────────────────────────────────────────────────────────────────────
// Digital Twin — Demo Topology & Simulation Scenarios
//
// Creates the reference grid topology:
//
//                    [Transformer T-1]
//                          │
//                     [Pole P-1]
//                    ╱           ╲
//              [Pole P-2]    [Pole P-3]
//              ╱      ╲          │       ╲
//        [House A] [House B] [House C] [Pole P-4]
//                                       ╱      ╲
//                                 [House D] [House E]
//                                                ╲
//                                            (diversion)
//
// The simulation cycles through 6 scenarios to demonstrate every
// flow state, including the theft diversion-branch animation.
// ─────────────────────────────────────────────────────────────────────────────

class DemoTopology {
  DemoTopology._();

  /// Logical canvas dimensions.
  static const double canvasWidth = 1000.0;
  static const double canvasHeight = 750.0;

  /// Build the demo topology.
  static TwinTopology create() {
    return TwinTopology(
      nodes: _nodes,
      edges: _edges,
    );
  }

  // ── Nodes ────────────────────────────────────────────────────────────────

  static const List<TwinNode> _nodes = [
    // Transformer
    TwinNode(
      id: 't1',
      label: 'Transformer T-1',
      type: TwinNodeType.transformer,
      position: Offset(500, 70),
      metadata: {
        'Capacity': '500 kVA',
        'Voltage': '11kV / 415V',
        'Colony': 'Sector 7-G',
      },
    ),

    // Pole nodes (feeders)
    TwinNode(
      id: 'p1',
      label: 'Pole P-1',
      type: TwinNodeType.feeder,
      position: Offset(500, 210),
      metadata: {'Type': 'Distribution Pole', 'Lines': '3-Phase'},
    ),
    TwinNode(
      id: 'p2',
      label: 'Pole P-2',
      type: TwinNodeType.feeder,
      position: Offset(250, 370),
      metadata: {'Type': 'Distribution Pole', 'Lines': '3-Phase'},
    ),
    TwinNode(
      id: 'p3',
      label: 'Pole P-3',
      type: TwinNodeType.feeder,
      position: Offset(720, 370),
      metadata: {'Type': 'Distribution Pole', 'Lines': '3-Phase'},
    ),
    TwinNode(
      id: 'p4',
      label: 'Pole P-4',
      type: TwinNodeType.feeder,
      position: Offset(830, 530),
      metadata: {'Type': 'Distribution Pole', 'Lines': 'Single-Phase'},
    ),

    // Houses
    TwinNode(
      id: 'ha',
      label: 'House A',
      type: TwinNodeType.house,
      position: Offset(140, 530),
      metadata: {
        'Meter': 'VG-2024-00142',
        'Connection': 'Single Phase',
        'Sanctioned': '5 kW',
      },
    ),
    TwinNode(
      id: 'hb',
      label: 'House B',
      type: TwinNodeType.house,
      position: Offset(360, 530),
      metadata: {
        'Meter': 'VG-2024-00207',
        'Connection': 'Single Phase',
        'Sanctioned': '5 kW',
      },
    ),
    TwinNode(
      id: 'hc',
      label: 'House C',
      type: TwinNodeType.house,
      position: Offset(610, 530),
      metadata: {
        'Meter': 'VG-2024-00318',
        'Connection': 'Single Phase',
        'Sanctioned': '7 kW',
      },
    ),
    TwinNode(
      id: 'hd',
      label: 'House D',
      type: TwinNodeType.house,
      position: Offset(730, 660),
      metadata: {
        'Meter': 'VG-2024-00425',
        'Connection': 'Single Phase',
        'Sanctioned': '5 kW',
      },
    ),
    TwinNode(
      id: 'house_e',
      label: 'House E',
      type: TwinNodeType.house,
      position: Offset(930, 660),
      metadata: {
        'Meter': 'VG-2024-00531',
        'Connection': 'Single Phase',
        'Sanctioned': '5 kW',
      },
    ),
  ];

  // ── Edges ────────────────────────────────────────────────────────────────

  static const List<TwinEdge> _edges = [
    // Main trunk
    TwinEdge(id: 'e_t1_p1', sourceId: 't1', targetId: 'p1'),

    // Left branch
    TwinEdge(id: 'e_p1_p2', sourceId: 'p1', targetId: 'p2'),
    TwinEdge(id: 'e_p2_ha', sourceId: 'p2', targetId: 'ha'),
    TwinEdge(id: 'e_p2_hb', sourceId: 'p2', targetId: 'hb'),

    // Right branch
    TwinEdge(id: 'e_p1_p3', sourceId: 'p1', targetId: 'p3'),
    TwinEdge(id: 'e_p3_hc', sourceId: 'p3', targetId: 'hc'),
    TwinEdge(id: 'e_p3_p4', sourceId: 'p3', targetId: 'p4'),
    TwinEdge(id: 'e_p4_hd', sourceId: 'p4', targetId: 'hd'),
    TwinEdge(id: 'e_p4_he', sourceId: 'p4', targetId: 'house_e'),

    // Diversion branch (theft — only rendered when House E is in theft state)
    TwinEdge(
      id: 'div_he',
      sourceId: 'house_e',
      targetId: '',
      isDiversion: true,
      diversionTarget: Offset(1040, 750),
    ),
  ];

  // ── Simulation Scenarios ─────────────────────────────────────────────────

  /// Number of simulation steps before cycling.
  static const int scenarioCount = 6;

  /// Duration of each scenario step.
  static const Duration scenarioDuration = Duration(seconds: 4);

  /// Returns the node runtime states for a given simulation step.
  static Map<String, NodeRuntimeState> scenarioStates(int step) {
    switch (step % scenarioCount) {
      // Step 0: All Normal — healthy grid
      case 0:
        return _allNormal();

      // Step 1: House C high consumption — above-average load
      case 1:
        return _allNormal()
          ..['hc'] = const NodeRuntimeState(
            flowState: FlowState.highConsumption,
            loadFactor: 1.45,
            anomalyScore: 0.05,
          )
          ..['p3'] = const NodeRuntimeState(
            flowState: FlowState.highConsumption,
            loadFactor: 1.2,
            anomalyScore: 0.02,
          );

      // Step 2: House D suspicious — anomaly flagged
      case 2:
        return _allNormal()
          ..['hd'] = const NodeRuntimeState(
            flowState: FlowState.suspicious,
            loadFactor: 0.35,
            anomalyScore: 0.45,
          )
          ..['p4'] = const NodeRuntimeState(
            flowState: FlowState.suspicious,
            loadFactor: 0.7,
            anomalyScore: 0.2,
          );

      // Step 3: House E theft — confirmed, diversion branch visible
      case 3:
        return _allNormal()
          ..['house_e'] = const NodeRuntimeState(
            flowState: FlowState.theft,
            loadFactor: 0.08,
            anomalyScore: 0.94,
          )
          ..['p4'] = const NodeRuntimeState(
            flowState: FlowState.suspicious,
            loadFactor: 0.5,
            anomalyScore: 0.3,
          );

      // Step 4: House A offline — meter disconnected
      case 4:
        return _allNormal()
          ..['ha'] = const NodeRuntimeState(
            flowState: FlowState.offline,
            loadFactor: 0.0,
            anomalyScore: 0.0,
          );

      // Step 5: Mixed — multiple states simultaneously
      case 5:
        return _allNormal()
          ..['hc'] = const NodeRuntimeState(
            flowState: FlowState.highConsumption,
            loadFactor: 1.3,
            anomalyScore: 0.03,
          )
          ..['house_e'] = const NodeRuntimeState(
            flowState: FlowState.theft,
            loadFactor: 0.1,
            anomalyScore: 0.91,
          )
          ..['ha'] = const NodeRuntimeState(
            flowState: FlowState.offline,
            loadFactor: 0.0,
            anomalyScore: 0.0,
          )
          ..['p3'] = const NodeRuntimeState(
            flowState: FlowState.highConsumption,
            loadFactor: 1.15,
            anomalyScore: 0.02,
          )
          ..['p4'] = const NodeRuntimeState(
            flowState: FlowState.suspicious,
            loadFactor: 0.5,
            anomalyScore: 0.25,
          );

      default:
        return _allNormal();
    }
  }

  static Map<String, NodeRuntimeState> _allNormal() {
    return {
      for (final n in _nodes) n.id: const NodeRuntimeState(),
    };
  }
}
