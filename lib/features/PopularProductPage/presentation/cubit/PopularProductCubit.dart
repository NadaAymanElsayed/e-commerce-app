import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:markiti_store/features/PopularProductPage/presentation/cubit/product_state.dart';
import '../../../home/domain/models/product.dart';
import '../../domain/usecases/getPopulaRProductsUsecase.dart';

class PopularProductCubit extends Cubit<ProductState> {
  final GetPopularProductsUseCase getPopularProductsUseCase;
  final Future<List<Product>> Function()? getDummyPopularProductsUseCase;

  PopularProductCubit({
    required this.getPopularProductsUseCase,
    this.getDummyPopularProductsUseCase,
  }) : super(ProductInitial());

  Future<void> fetchPopularProducts() async {
    emit(ProductLoading());

    try {
      final products = await getPopularProductsUseCase();

      final validProducts = products.where((p) => !p.imageUrl.contains('placeholder.com')).toList();

      if (validProducts.isEmpty && getDummyPopularProductsUseCase != null) {
        print('No valid products from Firebase, using dummy...');
        final dummyProducts = await getDummyPopularProductsUseCase!();
        emit(Success(dummyProducts));
      } else {
        emit(Success(validProducts));
      }
    } catch (e) {
      print('Error fetching real data: $e');
      if (getDummyPopularProductsUseCase != null) {
        try {
          print('Using dummy data due to error...');
          final dummyProducts = await getDummyPopularProductsUseCase!();
          emit(Success(dummyProducts));
        } catch (_) {
          emit(ProductError("Failed to fetch popular products"));
        }
      } else {
        emit(ProductError("Failed to fetch popular products"));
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
