
import '../../../home/domain/models/product.dart';

abstract class PopularProductRepository {
  Future<List<Product>> getPopularProducts();
  Future<void> addProduct(Product product);
}

abstract class BuyAgainProductRepository {
  Future<List<Product>> getBuyAgainProducts();
  Future<void> addProduct(Product product);
}

abstract class BestForYouProductRepository {
  Future<List<Product>> getBestForYouProducts();
  Future<void> addProduct(Product product);
}



