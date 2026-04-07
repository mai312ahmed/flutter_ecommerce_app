import 'package:dartz/dartz.dart' hide Order;
import 'package:flutter_ecommerce_app/core/error/failures.dart';
import 'package:flutter_ecommerce_app/core/usecase/usecase.dart';
import 'package:flutter_ecommerce_app/features/orders/domain/entities/order.dart';
import 'package:flutter_ecommerce_app/features/orders/domain/repositories/order_repository.dart';
import 'package:injectable/injectable.dart' hide Order;

@lazySingleton
class GetOrdersUseCase implements UseCase<List<Order>, NoParams> {
  final OrderRepository repository;

  GetOrdersUseCase(this.repository);

  @override
  Future<Either<Failure, List<Order>>> call(NoParams params) async {
    return await repository.getOrders();
  }
}
