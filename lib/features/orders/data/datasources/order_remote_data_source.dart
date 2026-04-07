import 'package:flutter_ecommerce_app/features/orders/data/models/order_model.dart';

abstract class OrderRemoteDataSource {
  Future<OrderModel> placeOrder(OrderModel order);
  Future<List<OrderModel>> getOrders();
  Future<void> cancelOrder(String orderId);
  Future<void> returnOrder(String orderId);
  Future<void> cancelReturnOrder(String orderId);
  String get userId;
}
