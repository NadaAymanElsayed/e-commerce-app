import '../../../home/domain/models/product.dart';
import '../../repositories/productRepository.dart';

class GetBestForYouProductsUseCase {
  final BestForYouProductRepository repository;

  GetBestForYouProductsUseCase(this.repository);

  Future<List<Product>> call() async {
    return await repository.getBestForYouProducts();
  }
}
