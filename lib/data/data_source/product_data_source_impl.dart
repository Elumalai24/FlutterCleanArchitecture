import 'package:flutter_clean_arc_workout/core/network/api_service.dart';
import 'package:flutter_clean_arc_workout/data/data_source/product_data_source.dart';
import 'package:flutter_clean_arc_workout/domain/entity/product_entity.dart';

import '../model/product_model.dart';

class ProductDataSourceImpl implements ProductDataSource{
  final ApiService apiService;
  const ProductDataSourceImpl(this.apiService);
  @override
  Future<List<ProductEntity>> getProducts()async{
    final List<dynamic>? json = await apiService.getProducts();

    List<ProductEntity> products = json!.map((e) => Product.fromJson(e).toEntity()).toList();
    return products;
  }
}