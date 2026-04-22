import 'package:flutter/material.dart';
import 'package:flutter_clean_arc_workout/core/network/api_service.dart';
import 'package:flutter_clean_arc_workout/data/data_source/product_data_source_impl.dart';
import 'package:flutter_clean_arc_workout/domain/repository/product_repo.dart';
import 'package:flutter_clean_arc_workout/domain/use_case/get_products.dart';
import 'package:flutter_clean_arc_workout/presentation/screens/product_screen.dart';

import 'data/data_source/product_data_source.dart';
import 'data/repository/product_repo_impl.dart';

void main(){
  final ApiService apiService = ApiService();
  ProductRepository repo = ProductRepoImpl(apiService);
  GetProducts getProducts = GetProducts(repo);
  runApp(MaterialApp(home: MyApp(getProducts: getProducts)));
}

class MyApp extends StatelessWidget {
  final GetProducts getProducts;
  const MyApp({super.key, required this.getProducts});

  @override
  Widget build(BuildContext context) {
    return ProductScreen(getProducts: getProducts);
  }
}
