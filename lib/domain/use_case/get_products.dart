import 'package:flutter_clean_arc_workout/domain/entity/product_entity.dart';
import 'package:flutter_clean_arc_workout/domain/repository/product_repo.dart';

class GetProducts {
  final ProductRepository productRepository;
  GetProducts(this.productRepository);
  Future<List<ProductEntity>> call(){
    return productRepository.getProducts();
  }
}