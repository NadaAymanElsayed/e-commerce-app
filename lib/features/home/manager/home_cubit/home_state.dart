part of 'home_cubit.dart';

sealed class HomeState extends Equatable {
  const HomeState();

  @override
  List<Object> get props => [];
}

class HomeInitial extends HomeState {}

class HomeLoading extends HomeState {}

class HomeSuccess extends HomeState {
  // For now, it's just a success state without specific data

  final List<Product> popularProducts;
  final List<Product> bestForYouProducts;
  final List<Product> buyAgainProducts;
  // final List<String> banners;
  // final List<Category> categories;
  // final List<Brand> brands;

  const HomeSuccess({
    required this.popularProducts,
    required this.bestForYouProducts,
    required this.buyAgainProducts,
    // this.banners = const [],
    // this.categories = const [],
    // this.brands = const [],
  });

  @override
  List<Object> get props => [];
}

class HomeError extends HomeState {
  final String message;
  const HomeError(this.message);

  @override
  List<Object> get props => [message];
}
