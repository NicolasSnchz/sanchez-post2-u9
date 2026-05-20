import 'package:flutter_bloc/flutter_bloc.dart';

import '../model/product.dart';
import '../repository/product_repo.dart';

abstract class ProductEvent {}

class LoadProducts extends ProductEvent {}

abstract class ProductState {}

class ProductInitial extends ProductState {}

class ProductLoading extends ProductState {}

class ProductSuccess extends ProductState {
  final List<Product> products;

  ProductSuccess(this.products);
}

class ProductError extends ProductState {
  final String message;

  ProductError(this.message);
}

class ProductBloc extends Bloc<ProductEvent, ProductState> {
  final ProductRepository repository;

  ProductBloc(this.repository) : super(ProductInitial()) {
    on<LoadProducts>((event, emit) async {
      emit(ProductLoading());

      try {
        final products = await repository.getProducts();
        emit(ProductSuccess(products));
      } catch (error) {
        emit(ProductError(error.toString()));
      }
    });
  }
}
