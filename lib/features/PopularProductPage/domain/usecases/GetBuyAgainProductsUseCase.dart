import '../../../home/domain/models/product.dart';
import '../../repositories/productRepository.dart';

class GetBuyAgainProductsUseCase {
  final BuyAgainProductRepository repository;

  GetBuyAgainProductsUseCase(this.repository);

  Future<List<Product>> call() async {
    return await repository.getBuyAgainProducts();
  }
}
