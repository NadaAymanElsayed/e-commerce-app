import '../../../home/domain/models/product.dart';
import '../../domain/repositories/product_repository.dart';
import '../dummy/dummy_data.dart';

class DummyPopularRepository implements PopularProductRepository {
  @override
  Future<List<Product>> getPopularProducts() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return dummyPopularProducts;
  }

  @override
  Future<void> addProduct(Product product) async {
  }
}

class DummyBuyAgainRepository implements BuyAgainProductRepository {
  @override
  Future<List<Product>> getBuyAgainProducts() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return dummyBuyAgainProducts;
  }

  @override
  Future<void> addProduct(Product product) async {}
}

class DummyBestForYouRepository implements BestForYouProductRepository {
  @override
  Future<List<Product>> getBestForYouProducts() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return dummyBestForYouProducts;
  }

  @override
  Future<void> addProduct(Product product) async {}
}
