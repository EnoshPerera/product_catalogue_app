import 'package:flutter_catalogue_app/features/products/data/datasources/favourite_local_data_source.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  test('saves and restores favourite product IDs', () async {
    SharedPreferences.setMockInitialValues({});
    final preferences = await SharedPreferences.getInstance();
    final dataSource = FavouriteLocalDataSourceImpl(preferences);

    await dataSource.saveFavouriteIds({1, 4, 8});
    final favouriteIds = dataSource.getFavouriteIds();

    expect(favouriteIds, {1, 4, 8});
  });
}
