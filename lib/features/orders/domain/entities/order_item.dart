import 'package:equatable/equatable.dart';

class OrderItem extends Equatable {
  final int productId;
  final String productTitle;
  final String productImage;
  final double price;
  final int quantity;
  final String? color;
  final String? size;

  const OrderItem({
    required this.productId,
    required this.productTitle,
    required this.productImage,
    required this.price,
    required this.quantity,
    this.color,
    this.size,
  });

  double get totalPrice => price * quantity;

  @override
  List<Object?> get props => [
    productId,
    productTitle,
    productImage,
    price,
    quantity,
    color,
    size,
  ];
}
