import 'package:dartz/dartz.dart';
import 'package:flutter_ecommerce_app/core/error/failures.dart';
import 'package:flutter_ecommerce_app/features/cart/domain/entities/cart_item.dart';
import 'package:flutter_ecommerce_app/features/products/domain/entities/product.dart';

abstract class CartRepository {
  Future<Either<Failure, List<CartItem>>> getCartItems();
  Future<Either<Failure, Unit>> addToCart(
    Product product, {
    String? color,
    String? size,
  });
  Future<Either<Failure, Unit>> removeFromCart(CartItem item);
  Future<Either<Failure, Unit>> updateQuantity(CartItem item, int quantity);
  Future<Either<Failure, Unit>> updateCartItemDetails(
    CartItem item, {
    String? newColor,
    String? newSize,
  });
  Future<Either<Failure, Unit>> updateCartItemSelection(
    CartItem item,
    bool isSelected,
  );
  Future<Either<Failure, Unit>> clearCart();
  Future<Either<Failure, Unit>> clearSelectedCartItems();
  Future<Either<Failure, Unit>> syncCart();
}
