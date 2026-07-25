import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../bloc/product_bloc.dart';
import '../widgets/catalogue_header.dart';
import '../widgets/category_filter.dart';
import '../widgets/product_grid.dart';

class ProductScreenList extends StatelessWidget {
  const ProductScreenList({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.fromLTRB(20.w, 18.h, 20.w, 0),
          child: Column(
            children: [
              const Align(
                alignment: Alignment.centerLeft,
                child: CatalogueHeader(),
              ),
              SizedBox(height: 22.h),
              TextField(
                onChanged: (value) => context.read<ProductBloc>().add(
                  ProductSearchChanged(value),
                ),
                textInputAction: TextInputAction.search,
                decoration: const InputDecoration(
                  hintText: 'Search products',
                  prefixIcon: Icon(Icons.search_rounded),
                ),
              ),
              SizedBox(height: 16.h),
              const CategoryFilter(),
              SizedBox(height: 18.h),
              Expanded(
                child: BlocBuilder<ProductBloc, ProductState>(
                  builder: (context, state) {
                    return switch (state.status) {
                      ProductStatus.initial ||
                      ProductStatus.loading => const Center(
                        child: CircularProgressIndicator.adaptive(),
                      ),
                      ProductStatus.failure => Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.cloud_off_outlined, size: 48),
                            SizedBox(height: 16.h),
                            Text(
                              state.errorMessage ?? 'Something went wrong.',
                              textAlign: TextAlign.center,
                            ),
                            SizedBox(height: 16.h),
                            FilledButton.icon(
                              onPressed: () => context.read<ProductBloc>().add(
                                const ProductsRequested(),
                              ),
                              icon: const Icon(Icons.refresh_rounded),
                              label: const Text('Try again'),
                            ),
                          ],
                        ),
                      ),
                      ProductStatus.success when state.products.isEmpty =>
                        const Center(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.inventory_2_outlined, size: 48),
                              SizedBox(height: 16),
                              Text('No products available'),
                            ],
                          ),
                        ),
                      ProductStatus.success
                          when state.visibleProducts.isEmpty =>
                        const Center(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.search_off_rounded, size: 48),
                              SizedBox(height: 16),
                              Text('No matching products found'),
                            ],
                          ),
                        ),
                      ProductStatus.success => ProductGrid(
                        products: state.visibleProducts,
                      ),
                    };
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
