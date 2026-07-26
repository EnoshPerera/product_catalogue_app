import 'package:flutter_catalogue_app/features/products/data/datasources/favourite_local_data_source.dart';
import 'package:flutter_catalogue_app/features/products/domain/entities/product.dart';
import 'package:flutter_catalogue_app/features/products/domain/repositories/product_repository.dart';
import 'package:flutter_catalogue_app/features/products/domain/usecases/get_products_usecase.dart';
import 'package:flutter_catalogue_app/features/products/presentation/bloc/product_bloc.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const products = [
    Product(
      id: 1,
      name: 'Leather Backpack',
      category: 'Accessories',
      description: 'Description',
      imageUrl: 'image',
      price: 80,
    ),
    Product(
      id: 2,
      name: 'Running Shoes',
      category: 'Footwear',
      description: 'Description',
      imageUrl: 'image',
      price: 120,
    ),
  ];

  test(
    'loads and filters products using a case-insensitive substring',
    () async {
      final bloc = ProductBloc(
        GetProductsUseCase(_FakeProductRepository(products)),
        _FakeFavouriteLocalDataSource(),
      );
      addTearDown(bloc.close);

      bloc.add(const ProductsRequested());
      await bloc.stream.firstWhere(
        (state) => state.status == ProductStatus.success,
      );
      bloc.add(const ProductSearchChanged('BACK'));
      final filtered = await bloc.stream.firstWhere(
        (state) => state.searchQuery == 'BACK',
      );

      expect(filtered.visibleProducts, [products.first]);
    },
  );

  test('toggles favourites through events', () async {
    final bloc = ProductBloc(
      GetProductsUseCase(_FakeProductRepository(products)),
      _FakeFavouriteLocalDataSource(),
    );
    addTearDown(bloc.close);

    bloc.add(const ProductFavouriteToggled(1));
    final favourite = await bloc.stream.firstWhere(
      (state) => state.favouriteIds.contains(1),
    );
    expect(favourite.favouriteIds, contains(1));
  });
}

class _FakeFavouriteLocalDataSource implements FavouriteLocalDataSource {
  Set<int> ids = {};

  @override
  Set<int> getFavouriteIds() => ids;

  @override
  Future<void> saveFavouriteIds(Set<int> ids) async {
    this.ids = Set<int>.of(ids);
  }
}

class _FakeProductRepository implements ProductRepository {
  const _FakeProductRepository(this.products);

  final List<Product> products;

  @override
  Future<List<Product>> getProducts() async => products;
}
