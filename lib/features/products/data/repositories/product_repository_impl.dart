import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:flutter_ecommerce_app/core/error/failures.dart';
import 'package:flutter_ecommerce_app/core/error/exceptions.dart';
import 'package:flutter_ecommerce_app/core/connectivity/network_info.dart';
import 'package:flutter_ecommerce_app/features/products/data/datasources/product_remote_data_source.dart';
import 'package:flutter_ecommerce_app/features/products/data/datasources/product_local_data_source.dart';
import 'package:flutter_ecommerce_app/features/products/domain/entities/product.dart';
import 'package:flutter_ecommerce_app/features/products/domain/repositories/product_repository.dart';
import 'package:flutter/foundation.dart';

@LazySingleton(as: ProductRepository)
class ProductRepositoryImpl implements ProductRepository {
  final ProductRemoteDataSource remoteDataSource;
  final ProductLocalDataSource localDataSource;
  final NetworkInfo networkInfo;

  ProductRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
    required this.networkInfo,
  });

  @override
  Future<Either<Failure, List<Product>>> getProducts({
    List<String>? categories,
    String? languageCode,
    int page = 1,
    int limit = 20,
  }) async {
    if (await networkInfo.isConnected) {
      try {
        final products = await remoteDataSource.getProducts(
          categories: categories,
          languageCode: languageCode,
          page: page,
          limit: limit,
        );

        await localDataSource.cacheProducts(products);

        return Right(products);
      } catch (e) {
        debugPrint(
          '?? [ProductRepository] Remote fetch failed, falling back to local: $e',
        );
        return _getLocalProducts(categories);
      }
    } else {
      return _getLocalProducts(categories);
    }
  }

  Future<Either<Failure, List<Product>>> _getLocalProducts(
    List<String>? categories,
  ) async {
    try {
      final localProducts = await localDataSource.getLastProducts();
      if (categories != null && categories.isNotEmpty) {
        return Right(
          localProducts.where((p) => categories.contains(p.category)).toList(),
        );
      }
      return Right(localProducts);
    } on CacheException {
      return Left(CacheFailure());
    }
  }

  @override
  Future<Either<Failure, List<Product>>> searchProducts(
    String query, {
    String? languageCode,
  }) async {
    if (await networkInfo.isConnected) {
      try {
        final products = await remoteDataSource.getProducts(
          languageCode: languageCode,
          limit: 100,
        );
        final filteredProducts = _filterProducts(products, query);
        return Right(filteredProducts);
      } catch (e) {
        return _getLocalSearch(query);
      }
    } else {
      return _getLocalSearch(query);
    }
  }

  Future<Either<Failure, List<Product>>> _getLocalSearch(String query) async {
    try {
      final localProducts = await localDataSource.getLastProducts();
      final filteredProducts = _filterProducts(localProducts, query);
      return Right(filteredProducts);
    } on CacheException {
      return Left(CacheFailure());
    }
  }

  List<Product> _filterProducts(List<Product> products, String query) {
    return products.where((product) {
      final q = query.toLowerCase();
      return product.titleAr.toLowerCase().contains(q) ||
          product.titleEn.toLowerCase().contains(q);
    }).toList();
  }

  @override
  Future<Either<Failure, Product>> getProductById(int id) async {
    if (await networkInfo.isConnected) {
      try {
        final product = await remoteDataSource.getProductById(id);

        await localDataSource.cacheProducts([product]);
        return Right(product);
      } catch (e) {
        return _getLocalProductById(id);
      }
    } else {
      return _getLocalProductById(id);
    }
  }

  Future<Either<Failure, Product>> _getLocalProductById(int id) async {
    try {
      final product = await localDataSource.getProductById(id);
      if (product != null) {
        return Right(product);
      } else {
        return Left(CacheFailure());
      }
    } catch (e) {
      return Left(CacheFailure());
    }
  }

  @override
  Future<Either<Failure, List<String>>> getCategories() async {
    if (await networkInfo.isConnected) {
      try {
        final categories = await remoteDataSource.getCategories();
        return Right(categories);
      } catch (e) {
        return _getLocalCategories();
      }
    } else {
      return _getLocalCategories();
    }
  }

  Future<Either<Failure, List<String>>> _getLocalCategories() async {
    try {
      final localProducts = await localDataSource.getLastProducts();
      final categories = localProducts.map((e) => e.category).toSet().toList();
      return Right(categories);
    } on CacheException {
      return Left(CacheFailure());
    }
  }

  @override
  Future<Either<Failure, void>> clearCache() async {
    try {
      await localDataSource.clearCache();
      return const Right(null);
    } catch (e) {
      return Left(CacheFailure());
    }
  }
}
