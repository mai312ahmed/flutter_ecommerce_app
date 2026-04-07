import 'package:dartz/dartz.dart';
import 'package:flutter_ecommerce_app/core/error/failures.dart';
import 'package:flutter_ecommerce_app/core/usecase/usecase.dart';
import 'package:flutter_ecommerce_app/features/cart/domain/repositories/cart_repository.dart';
import 'package:flutter_ecommerce_app/features/products/domain/entities/product.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class AddToCartUseCase implements UseCase<Unit, AddToCartParams> {
  final CartRepository repository;

  AddToCartUseCase(this.repository);

  @override
  Future<Either<Failure, Unit>> call(AddToCartParams params) async {
    return await repository.addToCart(
      params.product,
      color: params.color,
      size: params.size,
    );
  }
}

class AddToCartParams {
  final Product product;
  final String? color;
  final String? size;

  AddToCartParams({required this.product, this.color, this.size});
}
