import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/cloud/cloud_functions_service.dart';

import '../../telemetry/data/repositories/telemetry_repository.dart';

// --- LIVE AGGREGATIONS FOR DASHBOARD ---
// Driven directly by the real-time ESP32 node telemetry data

final dailyLossProvider = Provider<double>((ref) {
  final telemetryAsync = ref.watch(liveTelemetryProvider('sector_7g'));
  return telemetryAsync.maybeWhen(
    data: (telemetryMap) {
      double totalLoss = 0.0;
      telemetryMap.values.forEach((telemetry) {
        totalLoss += telemetry.revenueLeakage;
      });
      return totalLoss;
    },
    orElse: () => 0.0,
  );
});

final weeklyLossProvider = Provider<double>((ref) => ref.watch(dailyLossProvider) * 7.0);
final monthlyLossProvider = Provider<double>((ref) => ref.watch(dailyLossProvider) * 30.0);
final annualProjectionProvider = Provider<double>((ref) => ref.watch(dailyLossProvider) * 365.0);

final recoveredRevenueProvider = Provider<double>((ref) => 125000.00); // Keep static for prototype
final pendingRecoveryProvider = Provider<double>((ref) => ref.watch(dailyLossProvider) * 0.4);
final recoveryRateProvider = Provider<double>((ref) => 73.5); // Keep static for prototype

final healthyNodesProvider = Provider<int>((ref) {
  return ref.watch(liveTelemetryProvider('sector_7g')).maybeWhen(
    data: (telemetryMap) => telemetryMap.values.where((t) => t.theftProbability <= 20).length,
    orElse: () => 0,
  );
});

final suspiciousNodesProvider = Provider<int>((ref) {
  return ref.watch(liveTelemetryProvider('sector_7g')).maybeWhen(
    data: (telemetryMap) => telemetryMap.values.where((t) => t.theftProbability > 20 && t.theftProbability <= 80).length,
    orElse: () => 0,
  );
});

final theftNodesProvider = Provider<int>((ref) {
  return ref.watch(liveTelemetryProvider('sector_7g')).maybeWhen(
    data: (telemetryMap) => telemetryMap.values.where((t) => t.theftProbability > 80).length,
    orElse: () => 0,
  );
});

final offlineNodesProvider = Provider<int>((ref) => 0);

// AI Insight specific to Revenue
final revenueAiInsightProvider = FutureProvider<Map<String, dynamic>>((ref) async {
  // Simulate network delay
  await Future.delayed(const Duration(seconds: 1));
  return {
    'forecast': 'Current trajectory indicates a 15% increase in non-technical losses over the next quarter if Zone C anomalies are not addressed.',
    'priorityZones': ['Zone C', 'Sector 7-G'],
    'suggestedActions': [
      'Deploy inspection team to Zone C immediately.',
      'Audit Phase 2 meter readings across Sector 7-G.',
    ]
  };
});
