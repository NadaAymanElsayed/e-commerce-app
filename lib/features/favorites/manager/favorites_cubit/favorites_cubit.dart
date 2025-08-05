import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/models/favorites_product_model.dart';
import '../../domain/repositories/favorites_repository.dart';
import 'favorites_states.dart';

class FavoritesCubit extends Cubit<FavoritesState> {
  final FavoritesRepository _favoritesRepository;
  final String userId;

  FavoritesCubit({
    required FavoritesRepository favoritesRepository,
    required this.userId,
  })  : _favoritesRepository = favoritesRepository,
        super(FavoritesInitial());

  Future<void> loadFavorites() async {
    emit(FavoritesLoading());
    try {
      final ids = await _favoritesRepository.loadFavorites(userId);
      emit(FavoritesSuccess(ids));
    } catch (e) {
      emit(FavoritesError('Failed to load favorites'));
    }
  }

  Future<void> toggleFavorite(FavoritesProductModel product) async {
    if (state is FavoritesSuccess) {
      final currentState = state as FavoritesSuccess;
      final ids = currentState.favProductsIds;
      final isFavorite = ids.contains(product.id);

      try {
        if (isFavorite) {
          await _favoritesRepository.removeFavorite(userId, product.id);
          final updatedIds = List<String>.from(ids)..remove(product.id);
          emit(FavoritesSuccess(updatedIds));
        } else {
          await _favoritesRepository.addFavorite(userId, product.id);
          final updatedIds = List<String>.from(ids)..add(product.id);
          emit(FavoritesSuccess(updatedIds));
        }
      } catch (e) {
        emit(FavoritesError('Failed to load products'));
      }
    }
  }
  bool isFavorite(String productId) {
    if (state is FavoritesSuccess) {
      return (state as FavoritesSuccess).favProductsIds.contains(productId);
    }
    return false;
  }
}
