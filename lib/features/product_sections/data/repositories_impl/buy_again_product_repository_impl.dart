import '../../../home/domain/models/product.dart';
import '../data_source/buy_again_product_remote_data_source.dart';
import '../../domain/repositories/product_repository.dart';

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


