import 'package:flutter_clean_arc_workout/domain/entity/product_entity.dart';

abstract class ProductDataSource {
  Future<List<ProductEntity>> getProducts();
}