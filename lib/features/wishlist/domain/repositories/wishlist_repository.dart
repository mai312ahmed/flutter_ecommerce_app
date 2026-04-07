import 'package:dartz/dartz.dart';
import 'package:flutter_ecommerce_app/core/error/failures.dart';
import 'package:flutter_ecommerce_app/features/products/domain/entities/product.dart';

abstract class WishlistRepository {
  Future<Either<Failure, List<Product>>> getWishlist();
  Future<Either<Failure, Unit>> toggleWishlist(Product product);
  Future<Either<Failure, bool>> isWishlisted(int productId);
  Future<Either<Failure, Unit>> syncWishlist();
}
