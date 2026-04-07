import 'package:dartz/dartz.dart' hide Order;
import 'package:flutter_ecommerce_app/core/error/failures.dart';
import 'package:flutter_ecommerce_app/features/cart/domain/entities/cart_item.dart';
import 'package:flutter_ecommerce_app/features/orders/domain/entities/order.dart';

abstract class OrderRepository {
  Future<Either<Failure, Order>> placeOrder({
    required List<CartItem> items,
    required double totalAmount,
    required double priceBeforeDiscount,
    required bool isFreeShipping,
    required double deliveryFee,
    required String shippingAddress,
    required String paymentMethod,
  });

  Future<Either<Failure, List<Order>>> getOrders();
  Future<Either<Failure, void>> cancelOrder(String orderId);
  Future<Either<Failure, void>> returnOrder(String orderId);
  Future<Either<Failure, void>> cancelReturnOrder(String orderId);
}
