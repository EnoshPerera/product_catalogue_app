import 'dart:convert';

import '../../../../core/constants/api_constants.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/network/api_client.dart';
import '../models/product_model.dart';

abstract interface class ProductRemoteDataSource {
  Future<List<ProductModel>> getProducts();
}

class ProductRemoteDataSourceImpl implements ProductRemoteDataSource {
  const ProductRemoteDataSourceImpl(this._apiClient);

  final ApiClient _apiClient;

  @override
  Future<List<ProductModel>> getProducts() async {
    final response = await _apiClient.get(ApiConstants.products);
    final decoded = jsonDecode(response);

    if (decoded is! Map<String, dynamic> || decoded['products'] is! List) {
      throw const ServerException();
    }

    try {
      return (decoded['products'] as List)
          .map((item) => ProductModel.fromJson(item as Map<String, dynamic>))
          .toList();
    } on Object {
      throw const ServerException();
    }
  }
}
