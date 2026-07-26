import '../../domain/entities/product.dart';
import '../../domain/repositories/product_repository.dart';
import '../datasources/product_data_source.dart';

class ProductRepositoryImpl implements ProductRepository {
  const ProductRepositoryImpl({required this.dataSource});

  final ProductDataSource dataSource;

  @override
  Future<List<Product>> getProducts() => dataSource.getProducts();
}
