import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'core/theme/app_theme.dart';
import 'features/products/data/datasources/mock_product_data_source.dart';
import 'features/products/data/repositories/product_repository_impl.dart';
import 'features/products/domain/repositories/product_repository.dart';
import 'features/products/presentation/bloc/product_bloc.dart';
import 'features/products/presentation/screens/product_screen_list.dart';
import 'features/settings/presentation/bloc/theme_bloc.dart';

void main() => runApp(const CatalogueApp());

class CatalogueApp extends StatelessWidget {
  const CatalogueApp({super.key});

  @override
  Widget build(BuildContext context) {
    return RepositoryProvider<ProductRepository>(
      create: (_) => const ProductRepositoryImpl(MockProductDataSource()),
      child: MultiBlocProvider(
        providers: [
          BlocProvider(create: (_) => ThemeBloc()),
          BlocProvider(
            create: (context) =>
                ProductBloc(context.read<ProductRepository>())
                  ..add(const ProductsRequested()),
          ),
        ],
        child: BlocBuilder<ThemeBloc, ThemeState>(
          builder: (context, themeState) {
            return ScreenUtilInit(
              designSize: const Size(390, 844),
              minTextAdapt: true,
              splitScreenMode: true,
              builder: (_, _) => MaterialApp(
                debugShowCheckedModeBanner: false,
                title: 'Coro Catalogue',
                theme: AppTheme.light,
                darkTheme: AppTheme.dark,
                themeMode: themeState.mode,
                home: const ProductScreenList(),
              ),
            );
          },
        ),
      ),
    );
  }
}
