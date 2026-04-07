import 'package:equatable/equatable.dart';
import 'package:flutter_ecommerce_app/features/orders/domain/entities/order_item.dart';

enum OrderStatus {
  received,
  confirmed,
  processing,
  shipped,
  outForDelivery,
  withDeliveryAgent,
  delivered,
  cancelled,
  returned,
}

class OrderStatusHistoryItem extends Equatable {
  final OrderStatus status;
  final DateTime date;

  const OrderStatusHistoryItem({required this.status, required this.date});

  @override
  List<Object> get props => [status, date];
}

class Order extends Equatable {
  final String id;
  final String userId;
  final DateTime date;
  final double finalPrice;
  final double priceBeforeDiscount;
  final bool isFreeShipping;
  final double deliveryFee;
  final OrderStatus status;
  final List<OrderItem> items;
  final List<int> productIds;
  final List<int> quantities;
  final String shippingAddress;
  final String paymentMethod;
  final List<OrderStatusHistoryItem> statusHistory;

  const Order({
    required this.id,
    required this.userId,
    required this.date,
    required this.finalPrice,
    required this.priceBeforeDiscount,
    required this.isFreeShipping,
    required this.deliveryFee,
    required this.status,
    required this.items,
    required this.productIds,
    required this.quantities,
    required this.shippingAddress,
    required this.paymentMethod,
    this.statusHistory = const [],
  });

  @override
  List<Object> get props => [
    id,
    userId,
    date,
    finalPrice,
    priceBeforeDiscount,
    isFreeShipping,
    deliveryFee,
    status,
    items,
    productIds,
    quantities,
    shippingAddress,
    paymentMethod,
    statusHistory,
  ];
}
