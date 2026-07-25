import 'package:flutter_catalogue_app/core/error/exceptions.dart';
import 'package:flutter_catalogue_app/features/products/data/datasources/product_remote_data_source.dart';
import 'package:flutter_catalogue_app/features/products/data/models/product_model.dart';
import 'package:flutter_catalogue_app/features/products/data/repositories/product_repository_impl.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('returns products when the remote request succeeds', () async {
    const products = [
      ProductModel(
        id: 1,
        name: 'Product',
        category: 'Category',
        description: 'Description',
        imageUrl: 'image',
        price: 10,
      ),
    ];
    final repository = ProductRepositoryImpl(
      remoteDataSource: _FakeRemoteDataSource(products: products),
    );

    final result = await repository.getProducts();

    expect(result, products);
  });

  test('passes a remote ServerException to the caller', () async {
    final repository = ProductRepositoryImpl(
      remoteDataSource: const _FakeRemoteDataSource(throwsError: true),
    );

    expect(repository.getProducts, throwsA(isA<ServerException>()));
  });
}

class _FakeRemoteDataSource implements ProductRemoteDataSource {
  const _FakeRemoteDataSource({
    this.products = const [],
    this.throwsError = false,
  });

  final List<ProductModel> products;
  final bool throwsError;

  @override
  Future<List<ProductModel>> getProducts() async {
    if (throwsError) throw const ServerException();
    return products;
  }
}
