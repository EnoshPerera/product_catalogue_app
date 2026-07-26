import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../bloc/product_bloc.dart';
import 'product_details_screen.dart';

class FavouriteProductsScreen extends StatelessWidget {
  const FavouriteProductsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Favourites')),
      body: BlocBuilder<ProductBloc, ProductState>(
        builder: (context, state) {
          final favouriteProducts = state.products
              .where((product) => state.favouriteIds.contains(product.id))
              .toList();

          if (favouriteProducts.isEmpty) {
            return const Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.favorite_border_rounded, size: 48),
                  SizedBox(height: 16),
                  Text('No favourite products yet'),
                ],
              ),
            );
          }

          return ListView.separated(
            padding: EdgeInsets.all(16.r),
            itemCount: favouriteProducts.length,
            separatorBuilder: (_, _) => SizedBox(height: 10.h),
            itemBuilder: (context, index) {
              final product = favouriteProducts[index];
              return Card(
                margin: EdgeInsets.zero,
                child: ListTile(
                  contentPadding: EdgeInsets.all(10.r),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => ProductDetailsScreen(product: product),
                      ),
                    );
                  },
                  leading: ClipRRect(
                    borderRadius: BorderRadius.circular(10.r),
                    child: Image.network(
                      product.imageUrl,
                      width: 64.r,
                      height: 64.r,
                      fit: BoxFit.cover,
                      errorBuilder: (_, _, _) => SizedBox(
                        width: 64.r,
                        height: 64.r,
                        child: const Icon(Icons.image_not_supported_outlined),
                      ),
                    ),
                  ),
                  title: Text(
                    product.name,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  subtitle: Text(
                    '\$${product.price.toStringAsFixed(2)}',
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.primary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  trailing: IconButton(
                    tooltip: 'Remove from favourites',
                    onPressed: () => context.read<ProductBloc>().add(
                      ProductFavouriteToggled(product.id),
                    ),
                    icon: Icon(
                      Icons.favorite_rounded,
                      color: colors.error,
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
