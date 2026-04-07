import 'package:dartz/dartz.dart';
import 'package:hive/hive.dart';
import 'package:injectable/injectable.dart';
import 'package:flutter_ecommerce_app/core/error/exceptions.dart';
import 'package:flutter_ecommerce_app/features/products/data/models/product_model.dart';

abstract class WishlistLocalDataSource {
  Future<List<ProductModel>> getWishlist();
  Future<Unit> addToWishlist(ProductModel product);
  Future<Unit> removeFromWishlist(int productId);
  Future<bool> isWishlisted(int productId);
  Future<void> clearWishlist();
}

@LazySingleton(as: WishlistLocalDataSource)
class WishlistLocalDataSourceImpl implements WishlistLocalDataSource {
  final Box<ProductModel> wishlistBox;

  WishlistLocalDataSourceImpl(@Named('wishlist_box') this.wishlistBox);

  @override
  Future<List<ProductModel>> getWishlist() async {
    try {
      return wishlistBox.values.toList();
    } catch (e) {
      throw CacheException();
    }
  }

  @override
  Future<Unit> addToWishlist(ProductModel product) async {
    try {
      await wishlistBox.put(product.id, product);
      return unit;
    } catch (e) {
      throw CacheException();
    }
  }

  @override
  Future<Unit> removeFromWishlist(int productId) async {
    try {
      await wishlistBox.delete(productId);
      return unit;
    } catch (e) {
      throw CacheException();
    }
  }

  @override
  Future<bool> isWishlisted(int productId) async {
    try {
      return wishlistBox.containsKey(productId);
    } catch (e) {
      throw CacheException();
    }
  }

  @override
  Future<void> clearWishlist() async {
    try {
      await wishlistBox.clear();
    } catch (e) {
      throw CacheException();
    }
  }
}
