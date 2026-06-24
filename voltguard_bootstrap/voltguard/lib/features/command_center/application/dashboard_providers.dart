import 'dart:async';
import 'dart:math';

import 'package:flutter_riverpod/flutter_riverpod.dart';

// ─────────────────────────────────────────────────────────────────────────────
// Command Center Dashboard — Mock Data Providers
// ─────────────────────────────────────────────────────────────────────────────

final networkHealthProvider = StateProvider<double>((ref) => 98.4);
final activeIncidentsProvider = StateProvider<int>((ref) => 2);
final riskScoreProvider = StateProvider<int>((ref) => 42);
final revenueImpactProvider = StateProvider<double>((ref) => -12450.0);
final colonyHealthProvider = StateProvider<String>((ref) => 'Stable');

class DashboardDataSimulator extends StateNotifier<void> {
  DashboardDataSimulator(this.ref) : super(null) {
    _startSimulation();
  }

  final Ref ref;
  Timer? _timer;
  final Random _random = Random();

  void _startSimulation() {
    _timer = Timer.periodic(const Duration(seconds: 3), (_) {
      // Fluctuate network health slightly
      final currentHealth = ref.read(networkHealthProvider);
      final newHealth = (currentHealth + (_random.nextDouble() * 0.4 - 0.2)).clamp(90.0, 100.0);
      ref.read(networkHealthProvider.notifier).state = newHealth;

      // Fluctuate risk score
      final currentRisk = ref.read(riskScoreProvider);
      final newRisk = (currentRisk + _random.nextInt(5) - 2).clamp(0, 100);
      ref.read(riskScoreProvider.notifier).state = newRisk;

      // Fluctuate revenue impact
      final currentRev = ref.read(revenueImpactProvider);
      final newRev = currentRev - (_random.nextDouble() * 50);
      ref.read(revenueImpactProvider.notifier).state = newRev;
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}

final dashboardSimulatorProvider = StateNotifierProvider<DashboardDataSimulator, void>((ref) {
  return DashboardDataSimulator(ref);
});

// Mock recent alerts
class Alert {
  Alert(this.id, this.title, this.time, this.severity);
  final String id;
  final String title;
  final String time;
  final String severity; // 'critical', 'warning', 'info'
}

final recentAlertsProvider = Provider<List<Alert>>((ref) {
  return [
    Alert('1', 'Theft Signature Detected - House E', '2m ago', 'critical'),
    Alert('2', 'Transformer T-1 Load > 90%', '15m ago', 'warning'),
    Alert('3', 'Substation Offline - Sector 4', '1h ago', 'critical'),
    Alert('4', 'Routine Maintenance Scheduled', '3h ago', 'info'),
  ];
});
