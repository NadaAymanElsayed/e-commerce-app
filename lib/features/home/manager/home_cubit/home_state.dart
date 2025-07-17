part of 'home_cubit.dart';

sealed class HomeState extends Equatable {
  const HomeState();

  @override
  List<Object> get props => [];
}

class HomeInitial extends HomeState {}

class HomeLoading extends HomeState {}

class HomeSuccess extends HomeState {
  // هنا ممكن تضيف الـ data اللي هتجيلك من الـ API زي قوائم المنتجات، الأقسام، البانرات
  // For now, it's just a success state without specific data
  const HomeSuccess();

  @override
  List<Object> get props => [];
}

class HomeError extends HomeState {
  final String message;
  const HomeError(this.message);

  @override
  List<Object> get props => [message];
}
