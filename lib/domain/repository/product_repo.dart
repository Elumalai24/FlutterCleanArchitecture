import 'package:flutter_clean_arc_workout/domain/entity/product_entity.dart';

abstract class ProductRepository{
  Future<List<ProductEntity>> getProducts();
}