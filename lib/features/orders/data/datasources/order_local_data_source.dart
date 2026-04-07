import 'package:hive/hive.dart';
import 'package:injectable/injectable.dart';
import 'package:flutter_ecommerce_app/core/error/exceptions.dart';
import 'package:flutter_ecommerce_app/features/orders/data/models/order_model.dart';

abstract class OrderLocalDataSource {
  Future<void> saveOrder(OrderModel order);
  Future<List<OrderModel>> getOrders();
}

@LazySingleton(as: OrderLocalDataSource)
class OrderLocalDataSourceImpl implements OrderLocalDataSource {
  final Box<OrderModel> orderBox;

  OrderLocalDataSourceImpl(@Named('orders_box') this.orderBox);

  @override
  Future<void> saveOrder(OrderModel order) async {
    try {
      await orderBox.put(order.id, order);
    } catch (e) {
      throw CacheException();
    }
  }

  @override
  Future<List<OrderModel>> getOrders() async {
    try {
      final orders = orderBox.values.toList();
      orders.sort((a, b) => b.date.compareTo(a.date));
      return orders;
    } catch (e) {
      throw CacheException();
    }
  }
}
