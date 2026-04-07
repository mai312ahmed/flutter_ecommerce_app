import 'package:dartz/dartz.dart';
import 'package:flutter_ecommerce_app/core/error/failures.dart';
import 'package:flutter_ecommerce_app/features/products/domain/entities/product.dart';

abstract class ProductRepository {
  Future<Either<Failure, List<Product>>> getProducts({
    List<String>? categories,
    String? languageCode,
    int page = 1,
    int limit = 20,
  });
  Future<Either<Failure, List<Product>>> searchProducts(
    String query, {
    String? languageCode,
  });
  Future<Either<Failure, Product>> getProductById(int id);
  Future<Either<Failure, List<String>>> getCategories();
  Future<Either<Failure, void>> clearCache();
}
