import 'package:flutter_ecommerce_app/features/products/data/models/product_model.dart';

abstract class WishlistRemoteDataSource {
  Future<List<int>> getWishlist();
  Future<void> addToWishlist(ProductModel product);
  Future<void> removeFromWishlist(int productId);
}
