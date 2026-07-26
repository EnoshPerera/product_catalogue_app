import 'package:shared_preferences/shared_preferences.dart';

abstract interface class FavouriteLocalDataSource {
  Set<int> getFavouriteIds();
  Future<void> saveFavouriteIds(Set<int> ids);
}

class FavouriteLocalDataSourceImpl implements FavouriteLocalDataSource {
  const FavouriteLocalDataSourceImpl(this._preferences);

  static const _favouritesKey = 'favourite_product_ids';

  final SharedPreferences _preferences;

  @override
  Set<int> getFavouriteIds() {
    final savedIds = _preferences.getStringList(_favouritesKey) ?? [];
    return savedIds.map(int.parse).toSet();
  }

  @override
  Future<void> saveFavouriteIds(Set<int> ids) async {
    await _preferences.setStringList(
      _favouritesKey,
      ids.map((id) => id.toString()).toList(),
    );
  }
}
