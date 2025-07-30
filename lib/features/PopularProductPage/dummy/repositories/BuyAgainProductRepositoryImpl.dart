import '../../../home/domain/models/product.dart';
import '../../data/BuyAgainProductRemoteDataSource.dart';
import '../../repositories/productRepository.dart';

class BuyAgainProductRepositoryImpl implements BuyAgainProductRepository {
  final BuyAgainProductRemoteDataSource remoteDataSource;

  BuyAgainProductRepositoryImpl(this.remoteDataSource);

  @override
  Future<List<Product>> getBuyAgainProducts() async {
    return await remoteDataSource.fetchProducts();
  }

  @override
  Future<void> addProduct(Product product) async {
    await remoteDataSource.addProduct(product);
  }
}


