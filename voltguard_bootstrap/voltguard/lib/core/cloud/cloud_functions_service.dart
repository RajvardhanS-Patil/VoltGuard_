import 'package:cloud_functions/cloud_functions.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../features/ai_advisor/domain/ai_advisor_report.dart';

final cloudFunctionsServiceProvider = Provider<CloudFunctionsService>((ref) {
  return CloudFunctionsService(FirebaseFunctions.instance);
});

class CloudFunctionsService {
  CloudFunctionsService(this._functions);

  final FirebaseFunctions _functions;

  /// Trigger the AI Advisor to generate a detailed summary for a specific incident.
  Future<AiAdvisorReport> generateAiSummary(String incidentId) async {
    try {
      // In a real environment, we'd call the cloud function:
      // final callable = _functions.httpsCallable('generateAiSummary');
      // final result = await callable.call({'incidentId': incidentId});
      // return AiAdvisorReport.fromJson(Map<String, dynamic>.from(result.data as Map));
      
      // For demo purposes, we return a mock structured report after a delay
      await Future.delayed(const Duration(seconds: 2));
      return AiAdvisorReport(
        summary: 'Significant discrepancy detected between Substation main feeder load and aggregated residential meters. A continuous, unmetered power draw has been identified originating near House E.',
        rootCause: 'Phase 2 Meter Bypass',
        confidenceScore: 94.2,
        supportingEvidence: [
          'Meter E reported 0kW consumption for 4 hours while ambient temperature exceeded 32°C.',
          'Substation Load Factor remained anomalously high (0.78) during expected off-peak periods.',
          'Voltage drop detected downstream of Node E consistent with unauthorized heavy load.',
        ],
        recommendations: [
          'Dispatch field crew to physically inspect House E meter casing for tampering.',
          'Verify integrity of the service drop cable connecting House E to the pole.',
          'Issue automated warning notice to resident regarding abnormal grid signatures.',
        ],
        riskExplanation: 'The risk score escalated from 5.0 to 96.0 due to the sustained duration of the anomaly and the high confidence matching of the Phase 2 Bypass fingerprint algorithm.',
      );
    } catch (e) {
      throw Exception('Failed to generate AI Summary: \$e');
    }
  }

  /// Run the Risk Engine over a colony's recent telemetry data.
  Future<Map<String, dynamic>> runRiskEngine(String colonyId) async {
    try {
      final callable = _functions.httpsCallable('runRiskEngine');
      final result = await callable.call({'colonyId': colonyId});
      return Map<String, dynamic>.from(result.data as Map);
    } catch (e) {
      throw Exception('Failed to run Risk Engine: \$e');
    }
  }

  /// Fingerprint a potential theft signature for a specific meter/node.
  Future<double> fingerprintTheftSignature(String nodeId) async {
    try {
      final callable = _functions.httpsCallable('fingerprintTheftSignature');
      final result = await callable.call({'nodeId': nodeId});
      return (result.data['confidenceScore'] as num).toDouble();
    } catch (e) {
      throw Exception('Failed to fingerprint theft signature: \$e');
    }
  }

  /// Manually trigger a notification generation (e.g., alert broadcast).
  Future<void> triggerNotification(String targetRole, String message) async {
    try {
      final callable = _functions.httpsCallable('triggerNotification');
      await callable.call({
        'targetRole': targetRole,
        'message': message,
      });
    } catch (e) {
      throw Exception('Failed to trigger notification: \$e');
    }
  }
}
