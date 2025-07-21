import 'dart:developer';

import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/models/product.dart';
import '../../domain/repositories/product_repository.dart';

part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  final ProductRepository _productRepository;
  HomeCubit(this._productRepository) : super(HomeInitial());

  // GET DATA
  Future<void> fetchHomeData() async {
    emit(HomeLoading());

    try {
      // final categories = await _homeRepository.getCategories();
      // final banners = await _homeRepository.getBanners();
      final popularProducts = await _productRepository.getPopularProducts();
      final bestForYouProducts = await _productRepository
          .getBestForYouProducts();

      // To take there time to get data
      await Future.delayed(const Duration(seconds: 1));

      emit(
        HomeSuccess(
          popularProducts: popularProducts,
          bestForYouProducts: bestForYouProducts,
          // banners: banners,
          // categories: categories,
          // brands: brands,
        ),
      );
    } catch (e) {
      emit(HomeError(e.toString()));
    }
  }

  // ADD PRODUCT
  Future<void> addNewProduct(Product product) async {
    emit(HomeLoading());
    try {
      await _productRepository.addProduct(product);
      await fetchHomeData();
      if (kDebugMode) {
        print('Product added successfully and data reloaded!');
      }
      // بعد الإضافة، ممكن تعمل reload للداتا عشان تظهر المنتجات الجديدة
      await fetchHomeData(); // ده هيعمل emit لـ HomeSuccess جديد بالمنتج المضاف
      log('Product added successfully and data reloaded!');
    } catch (e) {
      emit(HomeError('Failed to add product: ${e.toString()}'));
    }
  }
}
