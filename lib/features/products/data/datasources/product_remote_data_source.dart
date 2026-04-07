import 'package:flutter_ecommerce_app/features/products/data/models/product_model.dart';

abstract class ProductRemoteDataSource {
  Future<List<ProductModel>> getProducts({
    List<String>? categories,
    String? languageCode,
    int page = 1,
    int limit = 20,
  });
  Future<ProductModel> getProductById(int id);
  Future<List<String>> getCategories();
}
