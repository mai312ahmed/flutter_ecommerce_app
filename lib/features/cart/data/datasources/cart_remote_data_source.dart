import '../models/cart_item_model.dart';

abstract class CartRemoteDataSource {
  Future<List<Map<String, dynamic>>> getCartItems();
  Future<void> addToCart(CartItemModel item);
  Future<void> removeFromCart(String key);
  Future<void> updateCartItem(CartItemModel item);
  Future<void> clearCart();
}
