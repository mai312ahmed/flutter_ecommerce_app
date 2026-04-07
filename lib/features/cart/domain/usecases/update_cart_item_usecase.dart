import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_ecommerce_app/core/error/failures.dart';
import 'package:flutter_ecommerce_app/core/usecase/usecase.dart';
import 'package:flutter_ecommerce_app/features/cart/domain/repositories/cart_repository.dart';
import 'package:flutter_ecommerce_app/features/cart/domain/entities/cart_item.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class UpdateCartItemUseCase implements UseCase<Unit, UpdateCartItemParams> {
  final CartRepository repository;

  UpdateCartItemUseCase(this.repository);

  @override
  Future<Either<Failure, Unit>> call(UpdateCartItemParams params) async {
    return await repository.updateQuantity(params.item, params.quantity);
  }
}

class UpdateCartItemParams extends Equatable {
  final CartItem item;
  final int quantity;

  const UpdateCartItemParams({required this.item, required this.quantity});

  @override
  List<Object?> get props => [item, quantity];
}
