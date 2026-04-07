import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:flutter_ecommerce_app/core/error/failures.dart';
import 'package:flutter_ecommerce_app/core/usecase/usecase.dart';
import 'package:flutter_ecommerce_app/features/orders/domain/repositories/order_repository.dart';

@lazySingleton
class CancelReturnOrderUseCase implements UseCase<void, String> {
  final OrderRepository repository;

  CancelReturnOrderUseCase(this.repository);

  @override
  Future<Either<Failure, void>> call(String params) async {
    return await repository.cancelReturnOrder(params);
  }
}
