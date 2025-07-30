import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';

import '../../../../core/utils/backend_endpoint.dart';
import '../../domain/models/product.dart';
import '../../domain/repositories/product_repository.dart';

class ProductRepositoryImpl implements ProductRepository {
  final FirebaseFirestore _firestore;

  ProductRepositoryImpl({FirebaseFirestore? firestore})
      : _firestore = firestore ?? FirebaseFirestore.instance;

  @override
  Future<List<Product>> getPopularProducts() async {
    try {
      QuerySnapshot querySnapshot = await _firestore
          .collection(BackendEndpoint.products)
          .get();

      return querySnapshot.docs.map((doc) {
        final data = doc.data() as Map<String, dynamic>;
        return Product.fromFirestore(data, doc.id);
      }).toList();
    } catch (e) {
      if (kDebugMode) {
        print('Error getting popular products: $e');
      }
      log('Error getting popular products: $e');
      throw Exception('Failed to load popular products from Firebase.');
    }
  }

  @override
  Future<List<Product>> getBestForYouProducts() {
    return getPopularProducts();
  }

  @override
  Future<void> addProduct(Product product) async {
    try {
      await _firestore
          .collection('products')
          .add(product.toJson());

      if (kDebugMode) {
        print('Product added successfully to Firestore!');
      }
    } catch (e) {
      if (kDebugMode) {
        print('Error adding product to Firestore: $e');
      }
      log('Error adding product to Firestore: $e');
      throw Exception('Failed to add product to Firebase.');
    }
  }
}
