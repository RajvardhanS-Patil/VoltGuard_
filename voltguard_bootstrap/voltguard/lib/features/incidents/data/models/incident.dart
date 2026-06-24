import 'package:cloud_firestore/cloud_firestore.dart';

class Incident {
  const Incident({
    required this.id,
    required this.colonyId,
    required this.nodeId,
    required this.title,
    required this.description,
    required this.severity,
    required this.status,
    required this.timestamp,
    this.revenueImpact = 0.0,
    this.location,
    this.aiSummary,
    this.investigationRecords = const [],
  });

  final String id;
  final String colonyId;
  final String nodeId;
  final String title;
  final String description;
  final String severity; // 'critical', 'high', 'medium', 'low', 'info'
  final String status;   // 'open', 'investigating', 'resolved', 'false_positive'
  final DateTime timestamp;
  final double revenueImpact;
  final String? location;
  final String? aiSummary;
  final List<String> investigationRecords;

  factory Incident.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return Incident(
      id: doc.id,
      colonyId: data['colonyId'] as String? ?? '',
      nodeId: data['nodeId'] as String? ?? '',
      title: data['title'] as String? ?? 'Unknown Incident',
      description: data['description'] as String? ?? '',
      severity: data['severity'] as String? ?? 'info',
      status: data['status'] as String? ?? 'open',
      timestamp: (data['timestamp'] as Timestamp?)?.toDate() ?? DateTime.now(),
      revenueImpact: (data['revenueImpact'] as num?)?.toDouble() ?? 0.0,
      location: data['location'] as String?,
      aiSummary: data['aiSummary'] as String?,
      investigationRecords: List<String>.from(data['investigationRecords'] ?? []),
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'colonyId': colonyId,
      'nodeId': nodeId,
      'title': title,
      'description': description,
      'severity': severity,
      'status': status,
      'timestamp': Timestamp.fromDate(timestamp),
      'revenueImpact': revenueImpact,
      'location': location,
      'aiSummary': aiSummary,
      'investigationRecords': investigationRecords,
    };
  }
}
