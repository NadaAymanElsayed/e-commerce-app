import '../../../home/domain/models/product.dart';
import '../repositories/product_repository.dart';

class GetBuyAgainProductsUseCase {
  final BuyAgainProductRepository repository;

  GetBuyAgainProductsUseCase(this.repository);

  Future<List<Product>> call() async {
    return await repository.getBuyAgainProducts();
  }
}
