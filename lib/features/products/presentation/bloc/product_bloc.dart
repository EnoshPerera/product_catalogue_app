import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/product.dart';
import '../../domain/repositories/product_repository.dart';

part 'product_event.dart';
part 'product_state.dart';

class ProductBloc extends Bloc<ProductEvent, ProductState> {
  ProductBloc(this._repository) : super(const ProductState()) {
    on<ProductsRequested>(_onProductsRequested);
    on<ProductSearchChanged>(_onSearchChanged);
    on<ProductCategoryChanged>(_onCategoryChanged);
    on<ProductFavouriteToggled>(_onFavouriteToggled);
  }

  final ProductRepository _repository;

  Future<void> _onProductsRequested(
    ProductsRequested event,
    Emitter<ProductState> emit,
  ) async {
    emit(state.copyWith(status: ProductStatus.loading, clearError: true));
    try {
      final products = await _repository.getProducts();
      emit(state.copyWith(status: ProductStatus.success, products: products));
    } on Exception {
      emit(
        state.copyWith(
          status: ProductStatus.failure,
          errorMessage: 'We couldn’t load the catalogue. Please try again.',
        ),
      );
    }
  }

  void _onSearchChanged(
    ProductSearchChanged event,
    Emitter<ProductState> emit,
  ) {
    emit(state.copyWith(searchQuery: event.query));
  }

  void _onCategoryChanged(
    ProductCategoryChanged event,
    Emitter<ProductState> emit,
  ) {
    emit(state.copyWith(selectedCategory: event.category));
  }

  void _onFavouriteToggled(
    ProductFavouriteToggled event,
    Emitter<ProductState> emit,
  ) {
    final favourites = Set<int>.of(state.favouriteIds);
    favourites.contains(event.productId)
        ? favourites.remove(event.productId)
        : favourites.add(event.productId);
    emit(state.copyWith(favouriteIds: favourites));
  }
}
