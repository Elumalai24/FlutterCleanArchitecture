import 'package:flutter/material.dart';
import 'package:flutter_clean_arc_workout/core/network/api_service.dart';
import 'package:flutter_clean_arc_workout/data/data_source/product_data_source_impl.dart';
import 'package:flutter_clean_arc_workout/domain/repository/product_repo.dart';
import 'package:flutter_clean_arc_workout/domain/use_case/get_products.dart';
import 'package:flutter_clean_arc_workout/presentation/screens/product_screen.dart';

import 'core/di/get_it.dart';
import 'data/data_source/product_data_source.dart';
import 'data/repository/product_repo_impl.dart';

void main(){
  // final ApiService apiService = ApiService();
  // final dataSource = ProductDataSourceImpl(apiService);
  // final repo = ProductRepoImpl(dataSource);
  // GetProducts getProducts = GetProducts(repo);
   init();
  runApp(MaterialApp(home: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ProductScreen();
  }
}


