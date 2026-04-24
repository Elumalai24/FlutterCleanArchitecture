import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_clean_arc_workout/presentation/bloc/product_bloc/product_bloc.dart';

import '../../core/di/get_it.dart';
import '../../domain/use_case/get_products.dart';

class ProductScreen extends StatelessWidget {

  const ProductScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final getProducts = getIt<GetProducts>();
    return BlocProvider(
      create: (context) =>
      ProductBloc(getProducts)
        ..add(LoadProducts()),
      child: Scaffold(appBar: AppBar(),
        body: BlocBuilder<ProductBloc, ProductState>(
          builder: (context, state) {
            if(state is ProductLoaded){
              final products = state.products;
              return ListView.builder(
                itemCount: products.length,
                  itemBuilder: (context, index) {
                  final product = products[index];
                    return ListTile(title: Text(product.title));
                  });
            }
          return Center(child: CircularProgressIndicator(),);
          },
        ),
      ),
    );
  }
}


