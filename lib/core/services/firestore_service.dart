import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:markiti_store/core/services/database_service.dart';

class FirestoreService implements DataBaseService {

  FirebaseFirestore firestore = FirebaseFirestore.instance;

  Future<void> addUserData({
    required String path,
    required Map<String, dynamic> user,
  }) async {

    await firestore.collection(path).add(user);
  }
}
