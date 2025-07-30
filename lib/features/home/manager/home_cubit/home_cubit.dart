import 'dart:developer';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../product_sections/domain/repositories/product_repository.dart';
import '../../domain/models/product.dart';
part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  final PopularProductRepository popularRepository;
  final BuyAgainProductRepository buyAgainRepository;
  final BestForYouProductRepository bestForYouRepository;

  HomeCubit({
    required this.popularRepository,
    required this.buyAgainRepository,
    required this.bestForYouRepository,
  }) : super(HomeInitial());

  // GET DATA
  Future<void> fetchHomeData() async {
    emit(HomeLoading());

    try {
      final popularProducts = await popularRepository.getPopularProducts();
      final buyAgainProducts = await buyAgainRepository.getBuyAgainProducts();
      final bestForYouProducts = await bestForYouRepository.getBestForYouProducts();

      // To take there time to get data
      await Future.delayed(const Duration(seconds: 1));

      emit(
        HomeSuccess(
          popularProducts: popularProducts,
          buyAgainProducts: buyAgainProducts,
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
  Future<void> addNewProduct(Product product, String productType) async {
    // productType ممكن تكون 'popular', 'buyAgain', أو 'bestForYou' عشان تحددي الريبو اللي هيضاف فيه المنتج
    emit(HomeLoading());
    try {
      if (productType == 'popular') {
        await popularRepository.addProduct(product);
      } else if (productType == 'buyAgain') {
        await buyAgainRepository.addProduct(product);
      } else if (productType == 'bestForYou') {
        await bestForYouRepository.addProduct(product);
      } else {
        throw Exception('Unknown product type');
      }

      await fetchHomeData();

      if (kDebugMode) {
        print('Product added successfully and data reloaded!');
      }
      log('Product added successfully and data reloaded!');
    } catch (e) {
      emit(HomeError('Failed to add product: ${e.toString()}'));
    }
  }
}
