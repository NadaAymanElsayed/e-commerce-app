
import '../../data/models/cart_product_model.dart';

abstract class CartRepository {
  Future<List<CartProductModel>> loadCartItems();
  Future<void> addToCart(String userId, String productId);
  Future<void> removeFromCart(String userId, String productId);
  Future<void> updateQuantity(String userId, String productId, int quantity);
}