import 'dart:developer';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:markiti_store/core/services/database_service.dart';

class FirestoreService implements DatabaseService {

  final FirebaseFirestore firestore = FirebaseFirestore.instance;

  @override
  Future<void> addData({
    required String path,
    required Map<String, dynamic> data,
    String? documentId,
  }) async {

    try {
      if (documentId != null) {
        await firestore.collection(path).doc(documentId).set(data);

      } else {
        await firestore.collection(path).add(data);
      }

    } catch (e) {
      log('Error adding data to Firestore: $e');
      rethrow;
    }
  }
}