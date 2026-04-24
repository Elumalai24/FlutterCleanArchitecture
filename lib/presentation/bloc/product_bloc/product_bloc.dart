import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_clean_arc_workout/domain/entity/product_entity.dart';
import 'package:flutter_clean_arc_workout/domain/use_case/get_products.dart';

import '../../../data/model/product_model.dart';
part 'product_event.dart';
part 'product_state.dart';

class ProductBloc extends Bloc<ProductEvent, ProductState>{
  final GetProducts getProducts;
  ProductBloc(this.getProducts) : super(ProductInitial()){
    on<LoadProducts>((event, emit) async {
    try{
      emit(ProductLoading());
      final products = await getProducts();
      emit(ProductLoaded(products));
    }
    catch(e){
      print(e);
      emit(ProductError());
    }
    });
  }
}