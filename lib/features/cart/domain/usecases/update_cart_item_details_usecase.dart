import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_ecommerce_app/core/error/failures.dart';
import 'package:flutter_ecommerce_app/core/usecase/usecase.dart';
import 'package:flutter_ecommerce_app/features/cart/domain/repositories/cart_repository.dart';
import 'package:flutter_ecommerce_app/features/cart/domain/entities/cart_item.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class UpdateCartItemDetailsUseCase
    implements UseCase<Unit, UpdateCartItemDetailsParams> {
  final CartRepository repository;

  UpdateCartItemDetailsUseCase(this.repository);

  @override
  Future<Either<Failure, Unit>> call(UpdateCartItemDetailsParams params) async {
    return await repository.updateCartItemDetails(
      params.item,
      newColor: params.newColor,
      newSize: params.newSize,
    );
  }
}

class UpdateCartItemDetailsParams extends Equatable {
  final CartItem item;
  final String? newColor;
  final String? newSize;

  const UpdateCartItemDetailsParams({
    required this.item,
    this.newColor,
    this.newSize,
  });

  @override
  List<Object?> get props => [item, newColor, newSize];
}
