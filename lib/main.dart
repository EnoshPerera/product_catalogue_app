import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import 'core/config/app_config.dart';
import 'core/network/api_client.dart';
import 'core/theme/app_theme.dart';
import 'features/products/data/datasources/favourite_local_data_source.dart';
import 'features/products/data/datasources/product_data_source.dart';
import 'features/products/data/datasources/product_mock_data_source.dart';
import 'features/products/data/datasources/product_remote_data_source.dart';
import 'features/products/data/repositories/product_repository_impl.dart';
import 'features/products/domain/usecases/get_products_usecase.dart';
import 'features/products/presentation/bloc/product_bloc.dart';
import 'main_navigation_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final preferences = await SharedPreferences.getInstance();
  runApp(
    CatalogueApp(
      favouriteLocalDataSource: FavouriteLocalDataSourceImpl(preferences),
    ),
  );
}

class CatalogueApp extends StatelessWidget {
  CatalogueApp({required this.favouriteLocalDataSource, super.key});

  final http.Client _httpClient = http.Client();
  final FavouriteLocalDataSource favouriteLocalDataSource;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => _createProductBloc()..add(const ProductsRequested()),
      child: ScreenUtilInit(
        designSize: const Size(390, 844),
        minTextAdapt: true,
        splitScreenMode: true,
        builder: (_, _) => MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Catalogue App',
          theme: AppTheme.light,
          darkTheme: AppTheme.dark,
          themeMode: ThemeMode.system,
          home: const MainNavigationScreen(),
        ),
      ),
    );
  }

  ProductBloc _createProductBloc() {
    final dataSource = _createProductDataSource();
    final repository = ProductRepositoryImpl(dataSource: dataSource);
    return ProductBloc(
      GetProductsUseCase(repository),
      favouriteLocalDataSource,
    );
  }

  ProductDataSource _createProductDataSource() {
    return switch (AppConfig.productDataMode) {
      ProductDataMode.api => ProductRemoteDataSourceImpl(
        ApiClient(_httpClient),
      ),
      ProductDataMode.mock => const ProductMockDataSource(),
      ProductDataMode.empty => const ProductMockDataSource(returnEmpty: true),
      ProductDataMode.error => const ProductMockDataSource(simulateError: true),
    };
  }
}
