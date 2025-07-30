import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../home/manager/home_cubit/home_cubit.dart';
import '../../domain/repositories/product_repository.dart';

class HomeCubit extends Cubit<HomeState> {
  final PopularProductRepository popularRepository;
  final BuyAgainProductRepository buyAgainRepository;
  final BestForYouProductRepository bestForYouRepository;

  // نسخ من repositories_impl للبيانات الوهمية
  final PopularProductRepository dummyPopularRepository;
  final BuyAgainProductRepository dummyBuyAgainRepository;
  final BestForYouProductRepository dummyBestForYouRepository;

  HomeCubit({
    required this.popularRepository,
    required this.buyAgainRepository,
    required this.bestForYouRepository,
    required this.dummyPopularRepository,
    required this.dummyBuyAgainRepository,
    required this.dummyBestForYouRepository,
  }) : super(HomeInitial());

  Future<void> fetchHomeData() async {
    emit(HomeLoading());
    try {
      final popular = await popularRepository.getPopularProducts();
      final buyAgain = await buyAgainRepository.getBuyAgainProducts();
      final bestForYou = await bestForYouRepository.getBestForYouProducts();

      emit(HomeSuccess(
        popularProducts: popular,
        buyAgainProducts: buyAgain,
        bestForYouProducts: bestForYou,
      ));
    } catch (e) {
      // لو فشل، نجرب البيانات الوهمية
      try {
        final popular = await dummyPopularRepository.getPopularProducts();
        final buyAgain = await dummyBuyAgainRepository.getBuyAgainProducts();
        final bestForYou = await dummyBestForYouRepository.getBestForYouProducts();

        emit(HomeSuccess(
          popularProducts: popular,
          buyAgainProducts: buyAgain,
          bestForYouProducts: bestForYou,
        ));
      } catch (dummyError) {
        emit(HomeError("Failed to load data from both real and dummy sources."));
      }
    }
  }
}
