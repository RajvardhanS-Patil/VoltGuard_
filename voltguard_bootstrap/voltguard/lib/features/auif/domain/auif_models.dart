class TheftFingerprint {
  const TheftFingerprint({
    required this.classification,
    required this.confidenceScore,
    required this.evidence,
  });

  final String classification; // e.g., 'Phase 2 Meter Bypass', 'Direct Hooking'
  final double confidenceScore; // 0.0 to 100.0
  final List<String> evidence;
}

class RiskEvolution {
  const RiskEvolution({
    required this.historicalRisk,
    required this.currentRisk,
    required this.predictedRisk,
    required this.escalationProbability,
    required this.trajectory,
  });

  final double historicalRisk;
  final double currentRisk;
  final double predictedRisk;
  final double escalationProbability; // 0.0 to 100.0
  final String trajectory; // e.g., 'Stable', 'Rapid Escalation', 'Decreasing'
}

class ColonyCorrelation {
  const ColonyCorrelation({
    required this.correlationScore,
    required this.clusterDetected,
    required this.riskPropagationRate,
    required this.affectedNeighbors,
  });

  final double correlationScore; // 0.0 to 100.0
  final bool clusterDetected;
  final String riskPropagationRate; // e.g., 'High', 'Low'
  final int affectedNeighbors;
}

class InvestigationPriority {
  const InvestigationPriority({
    required this.priorityScore,
    required this.ranking,
    required this.queueStatus,
  });

  final double priorityScore; // 0.0 to 100.0
  final int ranking; // 1 = highest priority
  final String queueStatus; // e.g., 'CRITICAL', 'HIGH', 'MEDIUM', 'LOW'
}

class AuifRecommendation {
  const AuifRecommendation({
    required this.recommendedActions,
    required this.suggestedInspections,
    required this.resourceAllocationAdvice,
  });

  final List<String> recommendedActions;
  final List<String> suggestedInspections;
  final String resourceAllocationAdvice;
}
