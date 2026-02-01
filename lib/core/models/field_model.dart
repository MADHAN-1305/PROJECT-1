import 'package:cloud_firestore/cloud_firestore.dart';

class FieldModel {
  final String id;
  final String userId;
  final String name;
  final double area;
  final String cropType;
  final DateTime plantedDate;
  final DateTime expectedHarvestDate;
  final double latitude;
  final double longitude;
  final String soilType;
  final double ph;
  final String status; // 'planting', 'growing', 'ready', 'harvested'
  final double estimatedYield;
  final List<String> diseaseHistory;

  FieldModel({
    required this.id,
    required this.userId,
    required this.name,
    required this.area,
    required this.cropType,
    required this.plantedDate,
    required this.expectedHarvestDate,
    required this.latitude,
    required this.longitude,
    required this.soilType,
    required this.ph,
    required this.status,
    required this.estimatedYield,
    required this.diseaseHistory,
  });

  factory FieldModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return FieldModel(
      id: doc.id,
      userId: data['userId'] ?? '',
      name: data['name'] ?? '',
      area: (data['area'] ?? 0.0).toDouble(),
      cropType: data['cropType'] ?? '',
      plantedDate: data['plantedDate'] != null
          ? (data['plantedDate'] as Timestamp).toDate()
          : DateTime.now(),
      expectedHarvestDate: data['expectedHarvestDate'] != null
          ? (data['expectedHarvestDate'] as Timestamp).toDate()
          : DateTime.now().add(const Duration(days: 90)),
      latitude: (data['latitude'] ?? 0.0).toDouble(),
      longitude: (data['longitude'] ?? 0.0).toDouble(),
      soilType: data['soilType'] ?? '',
      ph: (data['ph'] ?? 7.0).toDouble(),
      status: data['status'] ?? 'planting',
      estimatedYield: (data['estimatedYield'] ?? 0.0).toDouble(),
      diseaseHistory: List<String>.from(data['diseaseHistory'] ?? []),
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'userId': userId,
      'name': name,
      'area': area,
      'cropType': cropType,
      'plantedDate': Timestamp.fromDate(plantedDate),
      'expectedHarvestDate': Timestamp.fromDate(expectedHarvestDate),
      'latitude': latitude,
      'longitude': longitude,
      'soilType': soilType,
      'ph': ph,
      'status': status,
      'estimatedYield': estimatedYield,
      'diseaseHistory': diseaseHistory,
    };
  }
}
