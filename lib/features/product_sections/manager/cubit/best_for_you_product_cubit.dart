import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:markiti_store/features/product_sections/manager/cubit/product_state.dart';
import '../../../home/domain/models/product.dart';
import '../../domain/use_cases/get_best_for_you_products_use_case.dart';


class BestForYouProductCubit extends Cubit<ProductState> {
  final GetBestForYouProductsUseCase getBestForYouProductsUseCase;
  final Future<List<Product>> Function()? getDummyBestForYouProductsUseCase;  // تعديل هنا

  BestForYouProductCubit({
    required this.getBestForYouProductsUseCase,
    this.getDummyBestForYouProductsUseCase,
  }) : super(ProductInitial());

  Future<void> fetchBestForYouProducts() async {
    emit(ProductLoading());
    try {
      final products = await getBestForYouProductsUseCase();

      final validProducts = products.where((p) => !p.imageUrl.contains('placeholder.com')).toList();

      if (validProducts.isEmpty && getDummyBestForYouProductsUseCase != null) {
        print('No valid products from Firebase, using dummy for BestForYou...');
        final dummyProducts = await getDummyBestForYouProductsUseCase!();
        emit(Success(dummyProducts));
      } else {
        emit(Success(validProducts));
      }
    } catch (e) {
      print('Error fetching BestForYou real data: $e');
      if (getDummyBestForYouProductsUseCase != null) {
        try {
          print('Using dummy BestForYou data due to error...');
          final dummyProducts = await getDummyBestForYouProductsUseCase!();
          emit(Success(dummyProducts));
        } catch (_) {
          emit(ProductError("Failed to fetch best for you products"));
        }
      } else {
        emit(ProductError("Failed to fetch best for you products"));
      }
    }
  }

  void toggleFavorite(String id) {
    if (state is Success) {
      final current = state as Success;
      final updated = current.products.map((p) {
        return p.id == id ? p.copyWith(isFavorite: !p.isFavorite) : p;
      }).toList();
      emit(Success(updated));
    }
  }
}