part of 'product_bloc.dart';

enum ProductStatus { initial, loading, success, failure }

class ProductState extends Equatable {
  const ProductState({
    this.status = ProductStatus.initial,
    this.products = const [],
    this.searchQuery = '',
    this.selectedCategory = 'All',
    this.favouriteIds = const {},
    this.errorMessage,
  });

  final ProductStatus status;
  final List<Product> products;
  final String searchQuery;
  final String selectedCategory;
  final Set<int> favouriteIds;
  final String? errorMessage;

  List<String> get categories => [
    'All',
    ...{for (final product in products) product.category},
  ];

  List<Product> get visibleProducts {
    final query = searchQuery.trim().toLowerCase();
    return products
        .where((product) {
          final matchesSearch =
              query.isEmpty || product.name.toLowerCase().contains(query);
          final matchesCategory =
              selectedCategory == 'All' || product.category == selectedCategory;
          return matchesSearch && matchesCategory;
        })
        .toList(growable: false);
  }

  ProductState copyWith({
    ProductStatus? status,
    List<Product>? products,
    String? searchQuery,
    String? selectedCategory,
    Set<int>? favouriteIds,
    String? errorMessage,
    bool clearError = false,
  }) {
    return ProductState(
      status: status ?? this.status,
      products: products ?? this.products,
      searchQuery: searchQuery ?? this.searchQuery,
      selectedCategory: selectedCategory ?? this.selectedCategory,
      favouriteIds: favouriteIds ?? this.favouriteIds,
      errorMessage: clearError ? null : errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [
    status,
    products,
    searchQuery,
    selectedCategory,
    favouriteIds,
    errorMessage,
  ];
}
