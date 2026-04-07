import 'package:hive/hive.dart';
import 'package:injectable/injectable.dart';
import 'package:flutter_ecommerce_app/features/cart/data/models/cart_item_model.dart';
import 'package:flutter_ecommerce_app/core/error/exceptions.dart';

abstract class CartLocalDataSource {
  Future<List<CartItemModel>> getCartItems();
  Future<CartItemModel?> getCartItem(String key);
  Future<void> addToCart(CartItemModel item);
  Future<void> removeFromCart(String key);
  Future<void> updateQuantity(String key, int quantity);
  Future<void> clearCart();
}

@LazySingleton(as: CartLocalDataSource)
class CartLocalDataSourceImpl implements CartLocalDataSource {
  final Box<CartItemModel> cartBox;

  CartLocalDataSourceImpl(@Named('cart_box') this.cartBox);

  @override
  Future<List<CartItemModel>> getCartItems() async {
    try {
      return cartBox.values.toList();
    } catch (e) {
      throw CacheException();
    }
  }

  @override
  Future<CartItemModel?> getCartItem(String key) async {
    try {
      return cartBox.get(key);
    } catch (e) {
      throw CacheException();
    }
  }

  @override
  Future<void> addToCart(CartItemModel item) async {
    try {
      final key = _generateKey(item);
      await cartBox.put(key, item);
    } catch (e) {
      throw CacheException();
    }
  }

  @override
  Future<void> removeFromCart(String key) async {
    try {
      await cartBox.delete(key);
    } catch (e) {
      throw CacheException();
    }
  }

  @override
  Future<void> updateQuantity(String key, int quantity) async {
    try {
      final item = cartBox.get(key);
      if (item != null) {
        final updatedItem = CartItemModel(
          productModel: item.productModel,
          quantity: quantity,
          color: item.color,
          size: item.size,
          isSelected: item.isSelected,
        );
        await cartBox.put(key, updatedItem);
      } else {
        throw CacheException();
      }
    } catch (e) {
      throw CacheException();
    }
  }

  String _generateKey(CartItemModel item) {
    return '${item.productModel.id}_${item.color ?? "null"}_${item.size ?? "null"}';
  }

  @override
  Future<void> clearCart() async {
    try {
      await cartBox.clear();
    } catch (e) {
      throw CacheException();
    }
  }
}
