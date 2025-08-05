import '../../data/models/favorites_product_model.dart';

abstract class Product_Repository {
  Future<List<FavoritesProductModel>> getAllProducts();
  Future<List<FavoritesProductModel>> getProductsByIds(List<String> ids);
}
