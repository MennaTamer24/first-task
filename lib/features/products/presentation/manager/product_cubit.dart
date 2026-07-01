import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fake_store_task/features/products/data/repo/product_repo.dart';

import 'product_state.dart';

class ProductCubit extends Cubit<ProductState> {
  ProductCubit(this.productRepo) : super(ProductInitial());

  final ProductRepo productRepo;

  Future<void> getProducts() async {
    emit(ProductLoading());

    try {
      final products = await productRepo.getProducts();
      emit(ProductSuccess(products));
    } catch (e) {
      emit(ProductFailure(e.toString()));
    }
  }

  Future<void> getProductById(int id) async {
    emit(ProductLoading());

    try {
      final product = await productRepo.getProductById(id);
      emit(ProductDetailsSuccess(product));
    } catch (e) {
      emit(ProductFailure(e.toString()));
    }
  }
  
}
