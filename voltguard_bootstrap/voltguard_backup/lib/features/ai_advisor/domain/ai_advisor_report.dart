class AiAdvisorReport {
  const AiAdvisorReport({
    required this.summary,
    required this.rootCause,
    required this.confidenceScore,
    required this.supportingEvidence,
    required this.recommendations,
    required this.riskExplanation,
  });

  final String summary;
  final String rootCause;
  final double confidenceScore;
  final List<String> supportingEvidence;
  final List<String> recommendations;
  final String riskExplanation;

  factory AiAdvisorReport.fromJson(Map<String, dynamic> json) {
    return AiAdvisorReport(
      summary: json['summary'] as String? ?? '',
      rootCause: json['rootCause'] as String? ?? '',
      confidenceScore: (json['confidenceScore'] as num?)?.toDouble() ?? 0.0,
      supportingEvidence: (json['supportingEvidence'] as List<dynamic>?)?.map((e) => e as String).toList() ?? [],
      recommendations: (json['recommendations'] as List<dynamic>?)?.map((e) => e as String).toList() ?? [],
      riskExplanation: json['riskExplanation'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'summary': summary,
      'rootCause': rootCause,
      'confidenceScore': confidenceScore,
      'supportingEvidence': supportingEvidence,
      'recommendations': recommendations,
      'riskExplanation': riskExplanation,
    };
  }
}
