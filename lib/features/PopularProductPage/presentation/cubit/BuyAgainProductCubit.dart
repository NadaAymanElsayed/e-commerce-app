import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:markiti_store/features/PopularProductPage/presentation/cubit/product_state.dart';
import '../../../home/domain/models/product.dart';
import '../../domain/usecases/GetBuyAgainProductsUseCase.dart';

class BuyAgainProductCubit extends Cubit<ProductState> {
  final GetBuyAgainProductsUseCase getBuyAgainProductsUseCase;
  final Future<List<Product>> Function()? getDummyBuyAgainProductsUseCase;  // تعديل هنا

  BuyAgainProductCubit({
    required this.getBuyAgainProductsUseCase,
    this.getDummyBuyAgainProductsUseCase,
  }) : super(ProductInitial());

  Future<void> fetchBuyAgainProducts() async {
    emit(ProductLoading());

    try {
      final products = await getBuyAgainProductsUseCase();

      final validProducts = products.where((p) => !p.imageUrl.contains('placeholder.com')).toList();

      if (validProducts.isEmpty && getDummyBuyAgainProductsUseCase != null) {
        print('No valid Buy Again products from Firebase, using dummy...');
        final dummyProducts = await getDummyBuyAgainProductsUseCase!();
        emit(Success(dummyProducts));
      } else {
        emit(Success(validProducts));
      }
    } catch (e) {
      print('Error fetching Buy Again products: $e');
      if (getDummyBuyAgainProductsUseCase != null) {
        try {
          final dummyProducts = await getDummyBuyAgainProductsUseCase!();
          emit(Success(dummyProducts));
        } catch (_) {
          emit(ProductError("Failed to fetch buy again products"));
        }
      } else {
        emit(ProductError("Failed to fetch buy again products"));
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
