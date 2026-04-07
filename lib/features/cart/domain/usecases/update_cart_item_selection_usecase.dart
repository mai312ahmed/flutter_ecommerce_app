import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_ecommerce_app/core/error/failures.dart';
import 'package:flutter_ecommerce_app/core/usecase/usecase.dart';
import 'package:flutter_ecommerce_app/features/cart/domain/entities/cart_item.dart';
import 'package:flutter_ecommerce_app/features/cart/domain/repositories/cart_repository.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class UpdateCartItemSelectionUseCase
    implements UseCase<Unit, UpdateCartItemSelectionParams> {
  final CartRepository repository;

  UpdateCartItemSelectionUseCase(this.repository);

  @override
  Future<Either<Failure, Unit>> call(
    UpdateCartItemSelectionParams params,
  ) async {
    return await repository.updateCartItemSelection(
      params.item,
      params.isSelected,
    );
  }
}

class UpdateCartItemSelectionParams extends Equatable {
  final CartItem item;
  final bool isSelected;

  const UpdateCartItemSelectionParams({
    required this.item,
    required this.isSelected,
  });

  @override
  List<Object?> get props => [item, isSelected];
}
