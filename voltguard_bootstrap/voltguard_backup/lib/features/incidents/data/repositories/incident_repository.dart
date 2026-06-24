import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/incident.dart';

final incidentRepositoryProvider = Provider<IncidentRepository>((ref) {
  return IncidentRepository(FirebaseFirestore.instance);
});

/// Stream provider for all active incidents in a specific colony.
final activeIncidentsStreamProvider = StreamProvider.family<List<Incident>, String>((ref, colonyId) {
  final repo = ref.watch(incidentRepositoryProvider);
  return repo.watchActiveIncidents(colonyId);
});

/// Stream provider for all incidents (used by Incident Center).
final allIncidentsStreamProvider = StreamProvider.family<List<Incident>, String>((ref, colonyId) {
  final repo = ref.watch(incidentRepositoryProvider);
  return repo.watchAllIncidents(colonyId);
});

class IncidentRepository {
  IncidentRepository(this._firestore);

  final FirebaseFirestore _firestore;

  /// Watch active (non-resolved) incidents for a specific colony.
  Stream<List<Incident>> watchActiveIncidents(String colonyId) {
    return _firestore
        .collection('incidents')
        .where('colonyId', isEqualTo: colonyId)
        .where('status', whereIn: ['open', 'investigating'])
        .orderBy('timestamp', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs.map(Incident.fromFirestore).toList());
  }

  /// Watch all incidents for a specific colony (no status filter).
  Stream<List<Incident>> watchAllIncidents(String colonyId) {
    return _firestore
        .collection('incidents')
        .where('colonyId', isEqualTo: colonyId)
        .orderBy('timestamp', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs.map(Incident.fromFirestore).toList());
  }

  /// Add a new incident (typically done via Cloud Functions, but available here).
  Future<void> addIncident(Incident incident) async {
    await _firestore
        .collection('incidents')
        .doc(incident.id)
        .set(incident.toFirestore());
  }

  /// Update incident status (e.g., mark as investigating).
  Future<void> updateIncidentStatus(String incidentId, String status) async {
    await _firestore
        .collection('incidents')
        .doc(incidentId)
        .update({'status': status});
  }

  /// Add an investigation record/note.
  Future<void> addInvestigationRecord(String incidentId, String record) async {
    await _firestore.collection('incidents').doc(incidentId).update({
      'investigationRecords': FieldValue.arrayUnion([record]),
    });
  }
}
