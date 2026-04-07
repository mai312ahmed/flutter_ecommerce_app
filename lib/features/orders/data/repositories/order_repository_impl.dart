import 'package:dartz/dartz.dart' hide Order;
import 'package:injectable/injectable.dart' hide Order;
import 'package:uuid/uuid.dart';
import 'package:flutter_ecommerce_app/core/error/exceptions.dart';
import 'package:flutter_ecommerce_app/core/error/failures.dart';
import 'package:flutter_ecommerce_app/features/cart/domain/entities/cart_item.dart';
import 'package:flutter_ecommerce_app/features/orders/data/datasources/order_remote_data_source.dart';
import 'package:flutter_ecommerce_app/features/orders/data/models/order_item_model.dart';
import 'package:flutter_ecommerce_app/features/orders/data/models/order_model.dart';
import 'package:flutter_ecommerce_app/features/orders/domain/entities/order.dart';
import 'package:flutter_ecommerce_app/features/orders/domain/repositories/order_repository.dart';

@LazySingleton(as: OrderRepository)
class OrderRepositoryImpl implements OrderRepository {
  final OrderRemoteDataSource remoteDataSource;
  final Uuid _uuid = const Uuid();

  OrderRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, Order>> placeOrder({
    required List<CartItem> items,
    required double totalAmount,
    required double priceBeforeDiscount,
    required bool isFreeShipping,
    required double deliveryFee,
    required String shippingAddress,
    required String paymentMethod,
  }) async {
    try {
      final orderId = _uuid.v4();
      final userId = remoteDataSource.userId;

      final orderItems = items.map((cartItem) {
        return OrderItemModel(
          productId: cartItem.product.id,
          productTitle: cartItem.product.localizedTitle('en'),
          productImage: cartItem.product.image,
          price: cartItem.product.price,
          quantity: cartItem.quantity,
          color: cartItem.color,
          size: cartItem.size,
        );
      }).toList();

      final orderModel = OrderModel(
        id: orderId,
        userId: userId,
        date: DateTime.now(),
        finalPrice: totalAmount,
        priceBeforeDiscount: priceBeforeDiscount,
        isFreeShipping: isFreeShipping,
        deliveryFee: deliveryFee,
        statusString: OrderStatus.received.name,
        orderItemsModel: orderItems,
        productIds: items.map((e) => e.product.id).toList(),
        quantities: items.map((e) => e.quantity).toList(),
        shippingAddress: shippingAddress,
        paymentMethod: paymentMethod,
        statusHistoryModel: [
          OrderStatusHistoryItemModel(
            statusString: OrderStatus.received.name,
            date: DateTime.now(),
          ),
        ],
      );

      await remoteDataSource.placeOrder(orderModel);

      return Right(orderModel);
    } on OutOfStockException catch (e) {
      return Left(OutOfStockFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<Order>>> getOrders() async {
    try {
      final orders = await remoteDataSource.getOrders();
      return Right(orders);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> cancelOrder(String orderId) async {
    try {
      await remoteDataSource.cancelOrder(orderId);
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> returnOrder(String orderId) async {
    try {
      await remoteDataSource.returnOrder(orderId);
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> cancelReturnOrder(String orderId) async {
    try {
      await remoteDataSource.cancelReturnOrder(orderId);
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
