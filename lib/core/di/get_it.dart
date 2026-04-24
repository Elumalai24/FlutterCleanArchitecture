import 'package:flutter_clean_arc_workout/core/network/api_service.dart';
import 'package:flutter_clean_arc_workout/data/data_source/product_data_source.dart';
import 'package:flutter_clean_arc_workout/data/repository/product_repo_impl.dart';
import 'package:flutter_clean_arc_workout/domain/repository/product_repo.dart';
import 'package:flutter_clean_arc_workout/domain/use_case/get_products.dart';
import 'package:get_it/get_it.dart';

import '../../data/data_source/product_data_source_impl.dart';

final getIt = GetIt.instance;

void init(){
  getIt.registerSingleton<ApiService>(ApiService());
  getIt.registerLazySingleton<ProductDataSource>(() => ProductDataSourceImpl(getIt()));
  getIt.registerLazySingleton<ProductRepository>(() => ProductRepoImpl(getIt()));
  getIt.registerLazySingleton(() => GetProducts(getIt()));
}