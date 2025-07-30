import '../../../home/domain/models/product.dart';
import '../../repositories/productRepository.dart';

class GetPopularProductsUseCase {
  final PopularProductRepository repository;

  GetPopularProductsUseCase(this.repository);

  Future<List<Product>> call() async {
    return await repository.getPopularProducts();
  }
}

