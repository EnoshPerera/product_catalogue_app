import '../models/product_model.dart';

abstract interface class ProductDataSource {
  Future<List<ProductModel>> getProducts();
}
