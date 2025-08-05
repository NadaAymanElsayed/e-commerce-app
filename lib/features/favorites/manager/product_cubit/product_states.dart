
import 'package:equatable/equatable.dart';

import '../../data/models/favorites_product_model.dart';


sealed class ProductState extends Equatable {
  const ProductState();

  @override
  List<Object> get props => [];
}

class ProductInitial extends ProductState {}

class ProductLoading extends ProductState {}

class ProductSuccess extends ProductState {

  final List<FavoritesProductModel> Products;

  const ProductSuccess({
    required this.Products,
  });

  @override
  List<Object> get props => [];
}

class ProductError extends ProductState {
  final String message;
  const ProductError(this.message);

  @override
  List<Object> get props => [message];
}
