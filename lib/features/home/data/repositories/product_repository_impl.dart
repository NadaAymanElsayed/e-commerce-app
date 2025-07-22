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
      // Get products from 'products' collection
      QuerySnapshot querySnapshot = await _firestore
          .collection(BackendEndpoint.products)
          .get();
      // Converting DocumentSnapshots to Product objects
      return querySnapshot.docs.map((doc) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
        return Product(
          id: doc.id.hashCode,
          title: data['title'] as String,
          price: (data['price'] as num).toDouble(),
          imageUrl: data['image'] as String,
          rating: (data['rating'] as num).toDouble(),
          reviewsCount: data['reviewsCount'] as int,
          isFavorite: data['isFavorite'] ?? false,
        );
      }).toList();
    } catch (e) {
      if (kDebugMode) {
        print('Error getting popular products: $e');
      }
      log('Error getting popular products: $e');
      // We can throw an exception here
      throw Exception('Failed to load popular products from Firebase.');
    }
  }

  // We can use the same method for demonstration purposes Like Best For You Products
  @override
  Future<List<Product>> getBestForYouProducts() {
    return getPopularProducts();
  }

  @override
  Future<void> addProduct(Product product) async {
    try {
      await _firestore
          .collection('products')
          .add(product.toJson()); // هنا بنستخدم toJson()
      if (kDebugMode) {
        print('Product added successfully to Firestore!');
      }
    } catch (e) {
      if (kDebugMode) {
        print('Error adding product to Firestore: $e');
      }
      log('Product added successfully to Firestore!');
    } catch (e) {
      log('Error adding product to Firestore: $e');
      throw Exception('Failed to add product to Firebase.');
    }
  }
}
