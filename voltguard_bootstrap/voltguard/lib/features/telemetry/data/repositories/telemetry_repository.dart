import 'package:firebase_database/firebase_database.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/node_telemetry.dart';

final telemetryRepositoryProvider = Provider<TelemetryRepository>((ref) {
  return TelemetryRepository(FirebaseDatabase.instance);
});

/// Stream provider for live grid telemetry. 
/// In a real deployment, the Digital Twin feature's `twinNodeStatesProvider` 
/// would be updated to watch this provider instead of the mock simulator.
final liveTelemetryProvider = StreamProvider.family<Map<String, NodeTelemetry>, String>((ref, colonyId) {
  final repo = ref.watch(telemetryRepositoryProvider);
  return repo.watchColonyTelemetry(colonyId);
});

class TelemetryRepository {
  TelemetryRepository(this._database);

  final FirebaseDatabase _database;

  /// Listens to high-frequency telemetry updates for an entire colony/sector
  Stream<Map<String, NodeTelemetry>> watchColonyTelemetry(String colonyId) {
    print('[DEBUG] TelemetryRepository: Listening to grid_telemetry/$colonyId');
    return _database.ref('grid_telemetry/$colonyId').onValue.map((event) {
      final snapshot = event.snapshot;
      print('[DEBUG] RTDB snapshot received. Exists: ${snapshot.exists}');
      
      if (!snapshot.exists || snapshot.value == null) {
        return {};
      }

      final data = snapshot.value as Map<dynamic, dynamic>;
      print('[DEBUG] JSON payload received: $data');
      final Map<String, NodeTelemetry> telemetryMap = {};

      data.forEach((key, value) {
        if (value is Map) {
          final telemetry = NodeTelemetry.fromJson(key.toString(), value);
          print('[DEBUG] NodeTelemetry deserialized for $key: ${telemetry.theftProbability}% theft prob');
          telemetryMap[key.toString()] = telemetry;
        }
      });

      print('[DEBUG] liveTelemetryProvider emitted value: ${telemetryMap.length} nodes');
      return telemetryMap;
    });
  }

  /// Sends a command to a specific node (e.g., smart meter disconnect relay)
  Future<void> sendNodeCommand(String colonyId, String nodeId, String command, Map<String, dynamic> payload) async {
    final commandRef = _database.ref('node_commands/$colonyId/$nodeId').push();
    await commandRef.set({
      'command': command,
      'payload': payload,
      'timestamp': ServerValue.timestamp,
      'status': 'pending',
    });
  }
}
