import 'package:fake_store_task/features/products/data/models/product_model.dart';

abstract class ProductRepo {
  Future<List<ProductModel>> getProducts();
  Future<ProductModel> getProductById(int id);
}
