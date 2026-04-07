import 'package:dartz/dartz.dart' hide Order;
import 'package:equatable/equatable.dart';
import 'package:flutter_ecommerce_app/core/error/failures.dart';
import 'package:flutter_ecommerce_app/core/usecase/usecase.dart';
import 'package:flutter_ecommerce_app/features/cart/domain/entities/cart_item.dart';
import 'package:flutter_ecommerce_app/features/orders/domain/entities/order.dart';
import 'package:flutter_ecommerce_app/features/orders/domain/repositories/order_repository.dart';
import 'package:injectable/injectable.dart' hide Order;

@lazySingleton
class PlaceOrderUseCase implements UseCase<Order, PlaceOrderParams> {
  final OrderRepository repository;

  PlaceOrderUseCase(this.repository);

  @override
  Future<Either<Failure, Order>> call(PlaceOrderParams params) async {
    return await repository.placeOrder(
      items: params.items,
      totalAmount: params.totalAmount,
      priceBeforeDiscount: params.priceBeforeDiscount,
      isFreeShipping: params.isFreeShipping,
      deliveryFee: params.deliveryFee,
      shippingAddress: params.shippingAddress,
      paymentMethod: params.paymentMethod,
    );
  }
}

class PlaceOrderParams extends Equatable {
  final List<CartItem> items;
  final double totalAmount;
  final double priceBeforeDiscount;
  final bool isFreeShipping;
  final double deliveryFee;
  final String shippingAddress;
  final String paymentMethod;

  const PlaceOrderParams({
    required this.items,
    required this.totalAmount,
    required this.priceBeforeDiscount,
    required this.isFreeShipping,
    required this.deliveryFee,
    required this.shippingAddress,
    required this.paymentMethod,
  });

  @override
  List<Object> get props => [
    items,
    totalAmount,
    priceBeforeDiscount,
    isFreeShipping,
    deliveryFee,
    shippingAddress,
    paymentMethod,
  ];
}
