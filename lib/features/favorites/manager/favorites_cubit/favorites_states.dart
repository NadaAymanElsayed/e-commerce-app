
abstract class FavoritesState {}

class FavoritesInitial extends FavoritesState {}

class FavoritesLoading extends FavoritesState {}

class FavoritesSuccess extends FavoritesState {
  final List<String> favProductsIds;

  FavoritesSuccess(this.favProductsIds);
}

class FavoritesError extends FavoritesState {
  final String message;

  FavoritesError(this.message);
}

