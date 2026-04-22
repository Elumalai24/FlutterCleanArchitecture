import 'package:flutter_clean_arc_workout/domain/entity/product_entity.dart';
import 'package:flutter_clean_arc_workout/domain/repository/product_repo.dart';

class ProductRepoImpl implements ProductRepository{
  final ProductRepository productRepository;
  ProductRepoImpl(this.productRepository);
  @override
  Future<List<ProductEntity>> getProducts()async{
    return productRepository.getProducts();
  }
}