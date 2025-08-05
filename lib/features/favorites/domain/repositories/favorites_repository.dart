abstract class FavoritesRepository {
  Future<List<String>> loadFavorites(String userId);
  Future<void> addFavorite(String userId, String productId);
  Future<void> removeFavorite(String userId, String productId);
}