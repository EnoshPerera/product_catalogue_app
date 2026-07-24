import '../../domain/entities/product.dart';
import '../../domain/repositories/product_repository.dart';
import '../datasources/mock_product_data_source.dart';

class ProductRepositoryImpl implements ProductRepository {
  const ProductRepositoryImpl(this._dataSource);

  final MockProductDataSource _dataSource;

  @override
  Future<List<Product>> getProducts() => _dataSource.fetchProducts();
}
