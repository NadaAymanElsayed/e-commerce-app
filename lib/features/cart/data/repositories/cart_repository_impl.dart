import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import '../../../../core/utils/backend_endpoint.dart';
import '../../domain/repositories/cart_repository.dart';
import '../models/cart_product_model.dart';


class CartRepositoryImpl implements CartRepository {
  final FirebaseFirestore firestore;

  CartRepositoryImpl(this.firestore);


  @override
  Future<List<CartProductModel>> loadCartItems() async {
    try {
      // Get products from 'products' collection
      QuerySnapshot querySnapshot = await firestore
          .collection(BackendEndpoint.products)
          .get();
      // Converting DocumentSnapshots to Product objects
      return querySnapshot.docs.map((doc) {
        final data = doc.data() as Map<String, dynamic>;
        return  CartProductModel.fromFirestore(data, doc.id);
      }).toList();
    } catch (e) {
      if (kDebugMode) {
        print('Error getting popular products: $e');
      }
      log('Error getting popular products: $e');
      throw Exception('Failed to load cart products from Firebase.');
    }
  }


  @override
  Future<void> addToCart(String userId, String productId) async {
    final docRef = firestore.collection('products').doc(userId).collection('cart').doc(productId);
    await docRef.set({'quantity': 1});
  }

  @override
  Future<void> removeFromCart(String userId, String productId) async {
    await firestore.collection('products').doc(userId).collection('cart').doc(productId).delete();
  }

  @override
  Future<void> updateQuantity(String userId, String productId, int quantity) async {
    final docRef = firestore.collection('products').doc(userId).collection('cart').doc(productId);
    await docRef.update({'quantity': quantity});
  }
}