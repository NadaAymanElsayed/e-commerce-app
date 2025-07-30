import '../../../home/domain/models/product.dart';
import '../../data/PopularProductRemoteDataSource.dart';
import '../../repositories/productRepository.dart';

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
