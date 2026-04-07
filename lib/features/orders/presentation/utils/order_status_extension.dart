import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_ecommerce_app/features/orders/domain/entities/order.dart';

extension OrderStatusX on OrderStatus {
  String get localizedName {
    switch (this) {
      case OrderStatus.received:
        return 'order_status.received'.tr();
      case OrderStatus.confirmed:
        return 'order_status.confirmed'.tr();
      case OrderStatus.processing:
        return 'order_status.processing'.tr();
      case OrderStatus.shipped:
        return 'order_status.shipped'.tr();
      case OrderStatus.outForDelivery:
        return 'order_status.out_for_delivery'.tr();
      case OrderStatus.withDeliveryAgent:
        return 'order_status.with_delivery_agent'.tr();
      case OrderStatus.delivered:
        return 'order_status.delivered'.tr();
      case OrderStatus.cancelled:
        return 'order_status.cancelled'.tr();
      case OrderStatus.returned:
        return 'order_status.returned'.tr();
    }
  }

  Color get color {
    switch (this) {
      case OrderStatus.received:
        return const Color(0xFFFFA500); // Orange
      case OrderStatus.confirmed:
        return const Color(0xFF2196F3); // Blue
      case OrderStatus.processing:
        return const Color(0xFF673AB7); // Deep Purple
      case OrderStatus.shipped:
        return const Color(0xFF3F51B5); // Indigo
      case OrderStatus.outForDelivery:
        return const Color(0xFF00BCD4); // Cyan
      case OrderStatus.withDeliveryAgent:
        return const Color(0xFF009688); // Teal
      case OrderStatus.delivered:
        return const Color(0xFF4CAF50); // Green
      case OrderStatus.cancelled:
        return const Color(0xFFF44336); // Red
      case OrderStatus.returned:
        return const Color(0xFF9E9E9E); // Grey
    }
  }
}
