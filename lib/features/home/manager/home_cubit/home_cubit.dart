import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  // final HomeRepository _homeRepository;
  // HomeCubit(this._homeRepository) : super(HomeInitial());
  HomeCubit() : super(HomeInitial());

  // GET DATA
  Future<void> fetchHomeData() async {
    emit(HomeLoading()); // ابدأ بحالة تحميل

    try {
      // final categories = await _homeRepository.getCategories();
      // final banners = await _homeRepository.getBanners();
      // final popularProducts = await _homeRepository.getPopularProducts();

      // To take there time to get data
      await Future.delayed(const Duration(seconds: 1));

      emit(const HomeSuccess());
    } catch (e) {
      emit(HomeError(e.toString()));
    }
  }
}
