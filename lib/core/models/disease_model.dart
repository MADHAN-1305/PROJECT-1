import 'package:cloud_firestore/cloud_firestore.dart';

class DiseaseAnalysisModel {
  final String id;
  final String fieldId;
  final String cropType;
  final String diseaseName;
  final double confidence;
  final String severity; // 'low', 'medium', 'high', 'critical'
  final String description;
  final List<String> treatments;
  final DateTime detectedDate;
  final String imageUrl;

  DiseaseAnalysisModel({
    required this.id,
    required this.fieldId,
    required this.cropType,
    required this.diseaseName,
    required this.confidence,
    required this.severity,
    required this.description,
    required this.treatments,
    required this.detectedDate,
    required this.imageUrl,
  });

  factory DiseaseAnalysisModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return DiseaseAnalysisModel(
      id: doc.id,
      fieldId: data['fieldId'] ?? '',
      cropType: data['cropType'] ?? '',
      diseaseName: data['diseaseName'] ?? '',
      confidence: (data['confidence'] ?? 0.0).toDouble(),
      severity: data['severity'] ?? 'low',
      description: data['description'] ?? '',
      treatments: List<String>.from(data['treatments'] ?? []),
      detectedDate: data['detectedDate'] != null
          ? (data['detectedDate'] as Timestamp).toDate()
          : DateTime.now(),
      imageUrl: data['imageUrl'] ?? '',
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'fieldId': fieldId,
      'cropType': cropType,
      'diseaseName': diseaseName,
      'confidence': confidence,
      'severity': severity,
      'description': description,
      'treatments': treatments,
      'detectedDate': Timestamp.fromDate(detectedDate),
      'imageUrl': imageUrl,
    };
  }
}
