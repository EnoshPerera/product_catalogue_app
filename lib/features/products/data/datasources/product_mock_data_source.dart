import 'dart:convert';

import 'package:flutter/services.dart';

import '../../../../core/error/exceptions.dart';
import '../models/product_model.dart';
import 'product_data_source.dart';

class ProductMockDataSource implements ProductDataSource {
  const ProductMockDataSource({
    this.returnEmpty = false,
    this.simulateError = false,
  });

  final bool returnEmpty;
  final bool simulateError;

  @override
  Future<List<ProductModel>> getProducts() async {
    await Future<void>.delayed(const Duration(seconds: 1));

    if (simulateError) throw const ServerException();
    if (returnEmpty) return [];

    final response = await rootBundle.loadString('assets/mock/products.json');
    final decoded = jsonDecode(response) as Map<String, dynamic>;
    final products = decoded['products'] as List;

    return products
        .map((item) => ProductModel.fromJson(item as Map<String, dynamic>))
        .toList();
  }
}
