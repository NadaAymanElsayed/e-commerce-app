import 'package:cloud_firestore/cloud_firestore.dart';

import '../../domain/repositories/favorites_repository.dart';

class FavoritesRepositoryImpl implements FavoritesRepository {
  final FirebaseFirestore firestore;

  FavoritesRepositoryImpl(this.firestore);

  @override
  Future<List<String>> loadFavorites(String userId) async {
    try {
      final snapshot = await firestore
          .collection('products')
          .doc(userId)
          .collection('favorites')
          .get();

      return snapshot.docs.map((doc) => doc.id).toList();
    } catch (e) {
      throw Exception('Failed to load favorites $e');
    }
  }

  @override
  Future<void> addFavorite(String userId, String productId) async {
    try {
      await firestore
          .collection('products')
          .doc(userId)
          .collection('favorites')
          .doc(productId)
          .set({'addedAt': FieldValue.serverTimestamp()});
    } catch (e) {
      throw Exception('Failed to add to favorites $e');
    }
  }

  @override
  Future<void> removeFavorite(String userId, String productId) async {
    try {
      await firestore
          .collection('products')
          .doc(userId)
          .collection('favorites')
          .doc(productId)
          .delete();
    } catch (e) {
      throw Exception('Failed to remove item from favorites $e');
    }
  }
}