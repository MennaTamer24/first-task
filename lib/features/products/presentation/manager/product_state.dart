import 'package:fake_store_task/features/products/data/models/product_model.dart';

abstract class ProductState {}

class ProductInitial extends ProductState {}

class ProductLoading extends ProductState {}

class ProductSuccess extends ProductState {
  final List<ProductModel> products;

  ProductSuccess(this.products);
}

class ProductDetailsSuccess extends ProductState {
  final ProductModel product;

  ProductDetailsSuccess(this.product);
}

class ProductFailure extends ProductState {
  final String message;

  ProductFailure(this.message);
}
