import '../models/product.dart';

abstract class ProductRepository {
  Future<List<Product>> getPopularProducts();
  Future<List<Product>> getBestForYouProducts();
  Future<void> addProduct(Product product);
}
