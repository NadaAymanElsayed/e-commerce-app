import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:markiti_store/features/favorites/manager/product_cubit/product_states.dart';

import '../../data/models/favorites_product_model.dart';
import '../../domain/repositories/product_repository.dart';

class ProductCubit extends Cubit<ProductState> {
  final Product_Repository _productRepository;

  ProductCubit(this._productRepository) : super(ProductInitial());

  Future<void> fetchProducts() async {
    emit(ProductLoading());

    try {
      final products = await _productRepository.getAllProducts();
      emit(ProductSuccess(Products: products));
    } catch (e) {
      emit(ProductError('Failed to load products'));
    }
  }

  List<FavoritesProductModel> get products {
    if (state is ProductSuccess) {
      return (state as ProductSuccess).Products;
    }
    return [];
  }
}