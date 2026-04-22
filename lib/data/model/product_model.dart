import '../../domain/entity/product_entity.dart';

class Product{
  final String title;
  final String id;
  Product({required this.title, required this.id});

  factory Product.fromJson(Map<String, dynamic> json){
    return Product(title: json['title'], id: json['id']);
  }

  ProductEntity toEntity(){
    return ProductEntity(
      title: title,
      id: id
    );
  }
}