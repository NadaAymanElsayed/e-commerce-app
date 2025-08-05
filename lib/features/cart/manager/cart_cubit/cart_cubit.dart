import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/models/cart_product_model.dart';
import '../../domain/repositories/cart_repository.dart';
import 'cart_states.dart';


class CartCubit extends Cubit<CartState> {
  final String userId;
  final CartRepository cartRepository;
  final FirebaseFirestore firestore;

  CartCubit({
    required this.userId,
    required this.cartRepository,
    required this.firestore,
  }) : super(CartLoading());

  Future<void> loadCart() async {
    emit(CartLoading());

    try {
      final snapshot = await firestore
          .collection('products')
          .doc(userId)
          .collection('cart')
          .get();

      final quantities = {for (var doc in snapshot.docs) doc.id: doc['quantity'] as int};

      final products = await cartRepository.loadCartItems();

      final cartItems = {
        for (var product in products)
          product: quantities[product.id] ?? 1,
      };

      emit(CartSuccess(cartItems.cast<CartProductModel, int>()));
    } catch (e) {

      emit(CartError('Failed to load Cart items'));
    }
  }

  Future<void> addToCart(CartProductModel product) async {
    try {
      final docRef = firestore
          .collection('products')
          .doc(userId)
          .collection('cart')
          .doc(product.id);

      final doc = await docRef.get();

      if (doc.exists) {
        await docRef.update({'quantity': (doc['quantity'] ?? 1) + 1});
      } else {
        await docRef.set({'quantity': 1});
      }

      await loadCart();
    } catch (e) {
      emit(CartError('فشل في إضافة المنتج للسلة'));
    }
  }

  Future<void> removeFromCart(CartProductModel product) async {
    try {
      await firestore
          .collection('products')
          .doc(userId)
          .collection('cart')
          .doc(product.id.toString())
          .delete();

      await loadCart();
    } catch (e) {
      emit(CartError('فشل في إزالة المنتج من السلة'));
    }
  }

  Future<void> updateQuantity(CartProductModel product, int quantity) async {
    if (quantity <= 0) {
      await removeFromCart(product);
      return;
    }

    try {
      await firestore
          .collection('products')
          .doc(userId)
          .collection('cart')
          .doc(product.id)
          .update({'quantity': quantity});

      await loadCart();
    } catch (e) {
      emit(CartError('فشل في تحديث الكمية'));
    }
  }
}