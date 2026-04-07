import 'package:equatable/equatable.dart';
import 'package:flutter_ecommerce_app/features/products/domain/entities/product.dart';

class CartItem extends Equatable {
  final Product product;
  final int quantity;
  final String? color;
  final String? size;
  final bool isSelected;

  const CartItem({
    required this.product,
    required this.quantity,
    this.color,
    this.size,
    this.isSelected = true,
  });

  double get totalPrice => product.price * quantity;

  CartItem copyWith({
    Product? product,
    int? quantity,
    String? color,
    String? size,
    bool? isSelected,
  }) {
    return CartItem(
      product: product ?? this.product,
      quantity: quantity ?? this.quantity,
      color: color ?? this.color,
      size: size ?? this.size,
      isSelected: isSelected ?? this.isSelected,
    );
  }

  @override
  List<Object?> get props => [product, quantity, color, size, isSelected];
}
