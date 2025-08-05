import 'package:cloud_firestore/cloud_firestore.dart';

import '../../domain/repositories/product_repository.dart';
import '../models/favorites_product_model.dart';

class Product_RepositoryImpl implements Product_Repository {
  final FirebaseFirestore firestore;

  Product_RepositoryImpl(this.firestore);

  @override
  Future<List<FavoritesProductModel>> getAllProducts() async {
    try {
      final snapshot = await firestore.collection('products').get();
      return snapshot.docs
          .map((doc) => FavoritesProductModel.fromFirestore(doc.data(), doc.id))
          .toList();
    } catch (e) {
      throw Exception('Failed to get all product $e');
    }
  }

  @override
  Future<List<FavoritesProductModel>> getProductsByIds(List<String> ids) async {
    try {
      if (ids.isEmpty) return [];

      final snapshot = await firestore
          .collection('products')
          .where(FieldPath.documentId, whereIn: ids)
          .get();

      return snapshot.docs
          .map((doc) => FavoritesProductModel.fromFirestore(doc.data(), doc.id))
          .toList();
    } catch (e) {
      throw Exception('Failed to load favorite products $e');
    }
  }
}
