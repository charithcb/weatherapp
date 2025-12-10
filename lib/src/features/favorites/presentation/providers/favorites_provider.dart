import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/favorite_city_model.dart';
import '../../data/favorites_db.dart';

class FavoritesNotifier extends StateNotifier<List<FavoriteCity>> {
  FavoritesNotifier() : super([]) {
    loadFavorites();
  }

  Future<void> loadFavorites() async {
    final items = await FavoritesDatabase.instance.getAll();
    state = items;
  }

  Future<void> addFavorite(String city) async {
    final newItem = FavoriteCity(city: city);
    await FavoritesDatabase.instance.insert(newItem);
    await loadFavorites();
  }

  Future<void> removeFavorite(int id) async {
    await FavoritesDatabase.instance.delete(id);
    await loadFavorites();
  }
}

final favoritesProvider =
StateNotifierProvider<FavoritesNotifier, List<FavoriteCity>>((ref) {
  return FavoritesNotifier();
});
