import '../../../../core/theme/electricity_flow_language.dart';
import '../../../digital_twin/application/twin_topology.dart';

class NodeTelemetry {
  const NodeTelemetry({
    required this.nodeId,
    required this.voltage,
    required this.supplyCurrent,
    required this.consumerCurrent,
    required this.mismatch,
    required this.powerFactor,
    required this.theftProbability,
    required this.aiRiskScore,
    required this.revenueLeakage,
    required this.timestamp,
  });

  final String nodeId;
  final double voltage;
  final double supplyCurrent;
  final double consumerCurrent;
  final double mismatch;
  final double powerFactor;
  final int theftProbability;
  final int aiRiskScore;
  final double revenueLeakage;
  final DateTime timestamp;

  factory NodeTelemetry.fromJson(String id, Map<dynamic, dynamic> json) {
    return NodeTelemetry(
      nodeId: id,
      voltage: (json['voltage'] as num?)?.toDouble() ?? 220.0,
      supplyCurrent: (json['supply_current'] as num?)?.toDouble() ?? 0.0,
      consumerCurrent: (json['consumer_current'] as num?)?.toDouble() ?? 0.0,
      mismatch: (json['mismatch'] as num?)?.toDouble() ?? 0.0,
      powerFactor: (json['power_factor'] as num?)?.toDouble() ?? 1.0,
      theftProbability: (json['theft_probability'] as num?)?.toInt() ?? 0,
      aiRiskScore: (json['ai_risk_score'] as num?)?.toInt() ?? 0,
      revenueLeakage: (json['revenue_leakage'] as num?)?.toDouble() ?? 0.0,
      timestamp: json['timestamp'] != null 
          ? DateTime.fromMillisecondsSinceEpoch(json['timestamp'] as int)
          : DateTime.now(),
    );
  }

  FlowState get _flowState {
    if (theftProbability > 80) return FlowState.theft;
    if (theftProbability > 50) return FlowState.suspicious;
    if (supplyCurrent > 8.0 && mismatch < 0.5) return FlowState.highConsumption;
    return FlowState.normal;
  }

  /// Converts this raw telemetry data into the runtime state expected by the Digital Twin renderer.
  NodeRuntimeState toRuntimeState() {
    // Calculate load factor from supply current (assuming 20A max for load factor 2.0)
    double loadFactor = (supplyCurrent / 10.0).clamp(0.0, 2.0);
    double anomalyScore = (aiRiskScore / 100.0).clamp(0.0, 1.0);
    
    return NodeRuntimeState(
      flowState: _flowState,
      loadFactor: loadFactor,
      anomalyScore: anomalyScore,
    );
  }
}
