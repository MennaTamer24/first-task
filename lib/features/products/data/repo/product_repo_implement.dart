import 'package:fake_store_task/core/utils/api_services.dart';
import 'package:fake_store_task/features/products/data/models/product_model.dart';
import 'package:fake_store_task/features/products/data/repo/product_repo.dart';

class ProductRepoImplement implements ProductRepo {
  final ApiServices apiServices;

  ProductRepoImplement({required this.apiServices});
  @override
  Future<ProductModel> getProductById(int id) async {
    try {
      final data = await apiServices.get(endPoint: 'products/$id');
      return ProductModel.fromJson(data);
    } catch (e) {
      throw Exception('Failed to fetch product by ID');
    }
  }

  @override
  Future<List<ProductModel>> getProducts() async {
    try {
      final data = await apiServices.get(endPoint: 'products');

      List products = data['products'];

      return products.map((e) => ProductModel.fromJson(e)).toList();
    } catch (e) {
      throw Exception('Failed to fetch products');
    }
  }
}
