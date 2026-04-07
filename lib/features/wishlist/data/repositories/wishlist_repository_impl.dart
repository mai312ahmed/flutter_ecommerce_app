import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:flutter_ecommerce_app/core/error/exceptions.dart';
import 'package:flutter_ecommerce_app/core/error/failures.dart';
import 'package:flutter_ecommerce_app/features/products/data/models/product_model.dart';
import 'package:flutter_ecommerce_app/features/products/domain/entities/product.dart';
import 'package:flutter_ecommerce_app/features/products/domain/repositories/product_repository.dart';
import 'package:flutter_ecommerce_app/features/wishlist/data/datasources/wishlist_local_data_source.dart';
import 'package:flutter_ecommerce_app/features/wishlist/data/datasources/wishlist_remote_data_source.dart';
import 'package:flutter_ecommerce_app/features/wishlist/domain/repositories/wishlist_repository.dart';

@LazySingleton(as: WishlistRepository)
class WishlistRepositoryImpl implements WishlistRepository {
  final WishlistLocalDataSource localDataSource;
  final WishlistRemoteDataSource remoteDataSource;
  final ProductRepository productRepository;

  WishlistRepositoryImpl({
    required this.localDataSource,
    required this.remoteDataSource,
    required this.productRepository,
  });

  @override
  Future<Either<Failure, List<Product>>> getWishlist() async {
    try {
      final wishlist = await localDataSource.getWishlist();
      return Right(wishlist);
    } on AppException catch (e) {
      return Left(_mapExceptionToFailure(e));
    } catch (e) {
      return Left(GeneralFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Unit>> toggleWishlist(Product product) async {
    try {
      final isWishlisted = await localDataSource.isWishlisted(product.id);
      final productModel = ProductModel.fromEntity(product);

      if (isWishlisted) {
        await localDataSource.removeFromWishlist(product.id);
        await remoteDataSource.removeFromWishlist(product.id);
      } else {
        await localDataSource.addToWishlist(productModel);
        await remoteDataSource.addToWishlist(productModel);
      }
      return const Right(unit);
    } on AppException catch (e) {
      return Left(_mapExceptionToFailure(e));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, bool>> isWishlisted(int productId) async {
    try {
      final result = await localDataSource.isWishlisted(productId);
      return Right(result);
    } on AppException catch (e) {
      return Left(_mapExceptionToFailure(e));
    } catch (e) {
      return Left(CacheFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Unit>> syncWishlist() async {
    try {
      final remoteWishlistIds = await remoteDataSource.getWishlist();
      await localDataSource.clearWishlist();

      for (final productId in remoteWishlistIds) {
        final productResult = await productRepository.getProductById(productId);
        await productResult.fold((failure) async {}, (product) async {
          final productModel = product is ProductModel
              ? product
              : ProductModel.fromEntity(product);
          await localDataSource.addToWishlist(productModel);
        });
      }
      return const Right(unit);
    } on AppException catch (e) {
      return Left(_mapExceptionToFailure(e));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  Failure _mapExceptionToFailure(AppException exception) {
    if (exception is ServerException) {
      return ServerFailure(exception.message);
    } else if (exception is NetworkException) {
      return NetworkFailure(exception.message);
    } else if (exception is AuthException) {
      return AuthFailure(exception.message);
    } else if (exception is CacheException) {
      return CacheFailure(exception.message);
    } else {
      return GeneralFailure(exception.message);
    }
  }
}
