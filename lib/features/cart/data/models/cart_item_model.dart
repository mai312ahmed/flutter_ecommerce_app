import 'package:hive/hive.dart';
import 'package:flutter_ecommerce_app/features/cart/domain/entities/cart_item.dart';
import 'package:flutter_ecommerce_app/features/products/data/models/product_model.dart';
import 'package:flutter_ecommerce_app/features/products/domain/entities/product.dart';

part 'cart_item_model.g.dart';

@HiveType(typeId: 2)
class CartItemModel extends CartItem {
  @HiveField(0)
  final ProductModel productModel;

  @override
  @HiveField(1)
  final int quantity;

  @override
  @HiveField(2)
  final String? color;

  @override
  @HiveField(3)
  final String? size;

  @override
  @HiveField(4, defaultValue: true)
  final bool isSelected;

  const CartItemModel({
    required this.productModel,
    required this.quantity,
    this.color,
    this.size,
    this.isSelected = true,
  }) : super(
         product: productModel,
         quantity: quantity,
         color: color,
         size: size,
         isSelected: isSelected,
       );

  factory CartItemModel.fromEntity(CartItem item) {
    return CartItemModel(
      productModel: item.product is ProductModel
          ? item.product as ProductModel
          : ProductModel.fromEntity(item.product),
      quantity: item.quantity,
      color: item.color,
      size: item.size,
      isSelected: item.isSelected,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'productId': productModel.id,
      'quantity': quantity,
      'color': color,
      'size': size,
      'isSelected': isSelected,
    };
  }

  @override
  CartItemModel copyWith({
    Product? product,
    int? quantity,
    String? color,
    String? size,
    bool? isSelected,
  }) {
    return CartItemModel(
      productModel: product != null
          ? (product is ProductModel
                ? product
                : ProductModel.fromEntity(product))
          : productModel,
      quantity: quantity ?? this.quantity,
      color: color ?? this.color,
      size: size ?? this.size,
      isSelected: isSelected ?? this.isSelected,
    );
  }
}
