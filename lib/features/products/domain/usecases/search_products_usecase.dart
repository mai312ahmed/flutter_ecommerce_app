import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/product.dart';
import '../repositories/product_repository.dart';

@lazySingleton
class SearchProductsUseCase
    implements UseCase<List<Product>, SearchProductsParams> {
  final ProductRepository repository;

  SearchProductsUseCase(this.repository);

  @override
  Future<Either<Failure, List<Product>>> call(
    SearchProductsParams params,
  ) async {
    return await repository.searchProducts(
      params.query,
      languageCode: params.languageCode,
    );
  }
}

class SearchProductsParams extends Equatable {
  final String query;
  final String? languageCode;

  const SearchProductsParams({required this.query, this.languageCode});

  @override
  List<Object?> get props => [query, languageCode];
}
