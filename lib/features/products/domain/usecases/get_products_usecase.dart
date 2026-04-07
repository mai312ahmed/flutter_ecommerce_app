import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:flutter_ecommerce_app/core/error/failures.dart';
import 'package:flutter_ecommerce_app/core/usecase/usecase.dart';
import 'package:flutter_ecommerce_app/features/products/domain/entities/product.dart';
import 'package:flutter_ecommerce_app/features/products/domain/repositories/product_repository.dart';

@lazySingleton
class GetProductsUseCase implements UseCase<List<Product>, GetProductsParams> {
  final ProductRepository repository;

  GetProductsUseCase(this.repository);

  @override
  Future<Either<Failure, List<Product>>> call(GetProductsParams params) async {
    return await repository.getProducts(
      categories: params.categories,
      languageCode: params.languageCode,
      page: params.page,
      limit: params.limit,
    );
  }
}

class GetProductsParams {
  final List<String>? categories;
  final String? languageCode;
  final int page;
  final int limit;

  GetProductsParams({
    this.categories,
    this.languageCode,
    this.page = 1,
    this.limit = 20,
  });
}
