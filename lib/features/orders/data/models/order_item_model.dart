import 'package:hive/hive.dart';
// ignore_for_file: overridden_fields
import 'package:flutter_ecommerce_app/features/orders/domain/entities/order_item.dart';

part 'order_item_model.g.dart';

@HiveType(typeId: 3)
class OrderItemModel extends OrderItem {
  @override
  @HiveField(0)
  final int productId;
  @override
  @HiveField(1)
  final String productTitle;
  @override
  @HiveField(2)
  final String productImage;
  @override
  @HiveField(3)
  final double price;
  @override
  @HiveField(4)
  final int quantity;
  @override
  @HiveField(5)
  final String? color;
  @override
  @HiveField(6)
  final String? size;

  const OrderItemModel({
    required this.productId,
    required this.productTitle,
    required this.productImage,
    required this.price,
    required this.quantity,
    this.color,
    this.size,
  }) : super(
         productId: productId,
         productTitle: productTitle,
         productImage: productImage,
         price: price,
         quantity: quantity,
         color: color,
         size: size,
       );

  factory OrderItemModel.fromEntity(OrderItem item) {
    return OrderItemModel(
      productId: item.productId,
      productTitle: item.productTitle,
      productImage: item.productImage,
      price: item.price,
      quantity: item.quantity,
      color: item.color,
      size: item.size,
    );
  }

  factory OrderItemModel.fromJson(Map<String, dynamic> json) {
    return OrderItemModel(
      productId: (json['productId'] as num?)?.toInt() ?? 0,
      productTitle:
          json['productTitle'] as String? ?? json['title'] as String? ?? '',
      productImage:
          json['productImage'] as String? ?? json['image'] as String? ?? '',
      price: (json['price'] as num?)?.toDouble() ?? 0.0,
      quantity: (json['quantity'] as num?)?.toInt() ?? 1,
      color: json['color'] as String?,
      size: json['size'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'productId': productId,
      'productTitle': productTitle,
      'productImage': productImage,
      'price': price,
      'quantity': quantity,
      'color': color,
      'size': size,
    };
  }
}
