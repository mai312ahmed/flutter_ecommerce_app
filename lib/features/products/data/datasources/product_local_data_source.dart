import 'package:hive_flutter/hive_flutter.dart';
import 'package:flutter_ecommerce_app/features/products/data/models/product_model.dart';
import 'package:flutter_ecommerce_app/core/error/exceptions.dart';

abstract class ProductLocalDataSource {
  Future<List<ProductModel>> getLastProducts();

  Future<void> cacheProducts(List<ProductModel> products);

  Future<ProductModel?> getProductById(int id);

  Future<void> clearCache();
}

class ProductLocalDataSourceImpl implements ProductLocalDataSource {
  final Box<ProductModel> productBox;

  ProductLocalDataSourceImpl(this.productBox);

  @override
  Future<void> cacheProducts(List<ProductModel> products) async {
    final Map<int, ProductModel> productsMap = {
      for (var product in products) product.id: product,
    };
    await productBox.putAll(productsMap);
  }

  @override
  Future<List<ProductModel>> getLastProducts() async {
    if (productBox.isNotEmpty) {
      return productBox.values.toList();
    } else {
      throw CacheException();
    }
  }

  @override
  Future<ProductModel?> getProductById(int id) async {
    return productBox.get(id);
  }

  @override
  Future<void> clearCache() async {
    await productBox.clear();
  }
}
