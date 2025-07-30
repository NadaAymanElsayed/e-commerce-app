import '../../../home/domain/models/product.dart';
import '../../data/BestForYouProductRemoteDataSource.dart';
import '../../repositories/productRepository.dart';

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

