import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:http/http.dart' as http;

import 'core/network/api_client.dart';
import 'core/theme/app_theme.dart';
import 'features/products/data/datasources/product_remote_data_source.dart';
import 'features/products/data/repositories/product_repository_impl.dart';
import 'features/products/domain/usecases/get_products_usecase.dart';
import 'features/products/presentation/bloc/product_bloc.dart';
import 'features/products/presentation/screens/product_screen_list.dart';

void main() => runApp(CatalogueApp());

class CatalogueApp extends StatelessWidget {
  CatalogueApp({super.key});

  final http.Client _httpClient = http.Client();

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
          home: const ProductScreenList(),
        ),
      ),
    );
  }

  ProductBloc _createProductBloc() {
    final dataSource = ProductRemoteDataSourceImpl(ApiClient(_httpClient));
    final repository = ProductRepositoryImpl(remoteDataSource: dataSource);
    return ProductBloc(GetProductsUseCase(repository));
  }
}
