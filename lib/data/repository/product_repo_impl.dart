import 'package:flutter_clean_arc_workout/core/network/api_service.dart';
import 'package:flutter_clean_arc_workout/data/data_source/product_data_source.dart';
import 'package:flutter_clean_arc_workout/domain/entity/product_entity.dart';
import 'package:flutter_clean_arc_workout/domain/repository/product_repo.dart';

import '../model/product_model.dart';

class ProductRepoImpl implements ProductRepository{
  // final ApiService service;
  // final ProductRepository productRepository;
  final ProductDataSource productDataSource;
  ProductRepoImpl(this.productDataSource);
  @override
  Future<List<ProductEntity>> getProducts()async{
    // final List<dynamic>? json = await service.getProducts();
    //
    // List<ProductEntity> products = json!.map((e) => Product.fromJson(e).toEntity()).toList();
    // return products;
    // return service.getProducts();
    return productDataSource.getProducts();
  }
}