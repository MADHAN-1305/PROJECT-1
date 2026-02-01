import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/field_model.dart';
import '../models/disease_model.dart';

final authServiceProvider = Provider<FirebaseAuth>((ref) => FirebaseAuth.instance);
final firestoreProvider = Provider<FirebaseFirestore>((ref) => FirebaseFirestore.instance);

// User Fields Provider
final userFieldsProvider = FutureProvider<List<FieldModel>>((ref) async {
  final auth = ref.watch(authServiceProvider);
  final firestore = ref.watch(firestoreProvider);
  
  if (auth.currentUser == null) return [];
  
  final snapshot = await firestore
      .collection('fields')
      .where('userId', isEqualTo: auth.currentUser!.uid)
      .get();
  
  return snapshot.docs.map((doc) => FieldModel.fromFirestore(doc)).toList();
});

// Disease Analysis Provider
final diseaseAnalysisProvider = FutureProvider.family<List<DiseaseAnalysisModel>, String>((ref, fieldId) async {
  final firestore = ref.watch(firestoreProvider);
  
  final snapshot = await firestore
      .collection('disease_analysis')
      .where('fieldId', isEqualTo: fieldId)
      .orderBy('detectedDate', descending: true)
      .get();
  
  return snapshot.docs.map((doc) => DiseaseAnalysisModel.fromFirestore(doc)).toList();
});

// Create Field Provider
final createFieldProvider = FutureProvider.family<String, FieldModel>((ref, field) async {
  final firestore = ref.watch(firestoreProvider);
  final docRef = await firestore.collection('fields').add(field.toFirestore());
  return docRef.id;
});

// Weather Data Provider
final weatherDataProvider = FutureProvider.family<Map<String, dynamic>, String>((ref, fieldId) async {
  final firestore = ref.watch(firestoreProvider);
  
  final doc = await firestore.collection('fields').doc(fieldId).get();
  if (doc.exists) {
    final field = FieldModel.fromFirestore(doc);
    // This would typically call a weather API
    return {
      'temperature': 25.5,
      'humidity': 65,
      'rainfall': 2.5,
      'windSpeed': 10,
      'uvIndex': 6,
    };
  }
  
  return {};
});
