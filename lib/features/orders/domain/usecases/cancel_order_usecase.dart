import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:flutter_ecommerce_app/core/error/failures.dart';
import 'package:flutter_ecommerce_app/core/usecase/usecase.dart';
import 'package:flutter_ecommerce_app/features/orders/domain/repositories/order_repository.dart';

@lazySingleton
class CancelOrderUseCase implements UseCase<void, String> {
  final OrderRepository repository;

  CancelOrderUseCase(this.repository);

  @override
  Future<Either<Failure, void>> call(String params) async {
    return await repository.cancelOrder(params);
  }
}
