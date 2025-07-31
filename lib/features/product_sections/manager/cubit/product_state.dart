
import '../../../home/domain/models/product.dart';
abstract class ProductState {}

class ProductInitial extends ProductState {}

class ProductLoading extends ProductState {}

class ProductError extends ProductState {
  final String message;
  ProductError(this.message);
}

class Success extends ProductState {
  final List<Product> products;
  Success(this.products);
}

class SuccessAll extends ProductState {
  final List<Product> popularProducts;
  final List<Product> buyAgainProducts;
  final List<Product> bestForYouProducts;

  SuccessAll({
    required this.popularProducts,
    required this.buyAgainProducts,
    required this.bestForYouProducts,
  });
}


