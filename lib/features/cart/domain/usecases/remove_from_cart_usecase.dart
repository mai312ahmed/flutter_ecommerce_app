import 'package:dartz/dartz.dart';

import 'package:flutter_ecommerce_app/core/error/failures.dart';
import 'package:flutter_ecommerce_app/core/usecase/usecase.dart';
import 'package:flutter_ecommerce_app/features/cart/domain/repositories/cart_repository.dart';
import 'package:flutter_ecommerce_app/features/cart/domain/entities/cart_item.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class RemoveFromCartUseCase implements UseCase<Unit, CartItem> {
  final CartRepository repository;

  RemoveFromCartUseCase(this.repository);

  @override
  Future<Either<Failure, Unit>> call(CartItem item) async {
    return await repository.removeFromCart(item);
  }
}
