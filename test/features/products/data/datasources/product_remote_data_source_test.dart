import 'package:flutter_catalogue_app/core/error/exceptions.dart';
import 'package:flutter_catalogue_app/core/network/api_client.dart';
import 'package:flutter_catalogue_app/features/products/data/datasources/product_remote_data_source.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

void main() {
  test('maps the API response to catalogue products', () async {
    final client = MockClient(
      (_) async => http.Response('''
        {
          "products": [
            {
              "id": 1,
              "title": "Essence Mascara",
              "description": "A volumizing mascara.",
              "category": "beauty-products",
              "price": 9.99,
              "thumbnail": "https://example.com/mascara.webp"
            }
          ]
        }
        ''', 200),
    );
    final dataSource = ProductRemoteDataSourceImpl(ApiClient(client));
    addTearDown(client.close);

    final products = await dataSource.getProducts();

    expect(products, hasLength(1));
    expect(products.first.name, 'Essence Mascara');
    expect(products.first.category, 'beauty-products');
    expect(products.first.price, 9.99);
  });

  test('throws ServerException for an unsuccessful response', () async {
    final client = MockClient((_) async => http.Response('Unavailable', 503));
    final dataSource = ProductRemoteDataSourceImpl(ApiClient(client));
    addTearDown(client.close);

    expect(dataSource.getProducts, throwsA(isA<ServerException>()));
  });
}
