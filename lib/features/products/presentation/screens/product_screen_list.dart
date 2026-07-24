import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../bloc/product_bloc.dart';
import '../widgets/catalogue_header.dart';
import '../widgets/category_filter.dart';
import '../widgets/product_grid.dart';
import '../widgets/product_state_view.dart';

class ProductScreenList extends StatelessWidget {
  const ProductScreenList({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            SliverPadding(
              padding: EdgeInsets.fromLTRB(20.w, 18.h, 20.w, 0),
              sliver: const SliverToBoxAdapter(child: CatalogueHeader()),
            ),
            SliverPadding(
              padding: EdgeInsets.fromLTRB(20.w, 22.h, 20.w, 0),
              sliver: SliverToBoxAdapter(
                child: TextField(
                  onChanged: (value) => context.read<ProductBloc>().add(
                    ProductSearchChanged(value),
                  ),
                  textInputAction: TextInputAction.search,
                  decoration: const InputDecoration(
                    hintText: 'Search products',
                    prefixIcon: Icon(Icons.search_rounded),
                  ),
                ),
              ),
            ),
            SliverPadding(
              padding: EdgeInsets.only(top: 16.h),
              sliver: const SliverToBoxAdapter(child: CategoryFilter()),
            ),
            BlocBuilder<ProductBloc, ProductState>(
              builder: (context, state) {
                return switch (state.status) {
                  ProductStatus.initial ||
                  ProductStatus.loading => const ProductLoadingView(),
                  ProductStatus.failure => ProductErrorView(
                    message: state.errorMessage ?? 'Something went wrong.',
                    onRetry: () => context.read<ProductBloc>().add(
                      const ProductsRequested(),
                    ),
                  ),
                  ProductStatus.success when state.products.isEmpty =>
                    const ProductEmptyView(
                      icon: Icons.inventory_2_outlined,
                      title: 'The catalogue is empty',
                      message: 'New products will appear here.',
                    ),
                  ProductStatus.success when state.visibleProducts.isEmpty =>
                    const ProductEmptyView(
                      icon: Icons.search_off_rounded,
                      title: 'No products found',
                      message: 'Try another search or category.',
                    ),
                  ProductStatus.success => ProductGrid(
                    products: state.visibleProducts,
                  ),
                };
              },
            ),
          ],
        ),
      ),
    );
  }
}
