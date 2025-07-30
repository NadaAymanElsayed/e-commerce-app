import '../../../home/domain/models/product.dart';
import '../data_source/popular_product_remote_data_source.dart';
import '../../domain/repositories/product_repository.dart';

class PopularProductRepositoryImpl implements PopularProductRepository {
  final PopularProductRemoteDataSource remoteDataSource;

  PopularProductRepositoryImpl(this.remoteDataSource);

  @override
  Future<List<Product>> getPopularProducts() async {
    return await remoteDataSource.fetchProducts();
  }

  @override
  Future<void> addProduct(Product product) async {
    await remoteDataSource.addProduct(product);
  }
}
