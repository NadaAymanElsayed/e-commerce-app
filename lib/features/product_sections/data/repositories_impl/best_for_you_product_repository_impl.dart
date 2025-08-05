import '../../../home/domain/models/product.dart';
import '../data_source/best_for_you_product_remote_data_source.dart';
import '../../domain/repositories/product_repository.dart';

class BestForYouProductRepositoryImpl implements BestForYouProductRepository {
  final BestForYouProductRemoteDataSource remoteDataSource;

  BestForYouProductRepositoryImpl(this.remoteDataSource);

  @override
  Future<List<Product>> getBestForYouProducts() async {
    return await remoteDataSource.fetchProducts();
  }

  @override
  Future<void> addProduct(Product product) async {
    await remoteDataSource.addProduct(product);
  }
}

