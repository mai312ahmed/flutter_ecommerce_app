import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:flutter_ecommerce_app/core/error/exceptions.dart';
import 'package:flutter_ecommerce_app/core/error/failures.dart';
import 'package:flutter_ecommerce_app/features/cart/data/datasources/cart_local_data_source.dart';
import 'package:flutter_ecommerce_app/features/cart/data/datasources/cart_remote_data_source.dart';
import 'package:flutter_ecommerce_app/features/cart/data/models/cart_item_model.dart';
import 'package:flutter_ecommerce_app/features/cart/domain/entities/cart_item.dart';
import 'package:flutter_ecommerce_app/features/cart/domain/repositories/cart_repository.dart';
import 'package:flutter_ecommerce_app/features/products/data/models/product_model.dart';
import 'package:flutter_ecommerce_app/features/products/data/models/review_model.dart';
import 'package:flutter_ecommerce_app/features/products/domain/entities/product.dart';
import 'package:flutter_ecommerce_app/features/products/domain/repositories/product_repository.dart';

@LazySingleton(as: CartRepository)
class CartRepositoryImpl implements CartRepository {
  final CartLocalDataSource localDataSource;
  final CartRemoteDataSource remoteDataSource;
  final ProductRepository productRepository;

  CartRepositoryImpl({
    required this.localDataSource,
    required this.remoteDataSource,
    required this.productRepository,
  });

  @override
  Future<Either<Failure, List<CartItem>>> getCartItems() async {
    try {
      final items = await localDataSource.getCartItems();
      return Right(items);
    } on CacheException {
      return Left(CacheFailure());
    }
  }

  @override
  Future<Either<Failure, Unit>> addToCart(
    Product product, {
    String? color,
    String? size,
  }) async {
    try {
      final key = '${product.id}_${color ?? "null"}_${size ?? "null"}';
      final existingItem = await localDataSource.getCartItem(key);

      CartItemModel itemToSync;
      if (existingItem != null) {
        final newQuantity = existingItem.quantity + 1;
        await localDataSource.updateQuantity(key, newQuantity);
        itemToSync = existingItem.copyWith(quantity: newQuantity);
      } else {
        final productModel = _toProductModel(product);
        itemToSync = CartItemModel(
          productModel: productModel,
          quantity: 1,
          color: color,
          size: size,
        );
        await localDataSource.addToCart(itemToSync);
      }

      await remoteDataSource.addToCart(itemToSync);

      return const Right(unit);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Unit>> removeFromCart(CartItem item) async {
    try {
      final key =
          '${item.product.id}_${item.color ?? "null"}_${item.size ?? "null"}';
      await localDataSource.removeFromCart(key);

      await remoteDataSource.removeFromCart(key);

      return const Right(unit);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Unit>> updateQuantity(
    CartItem item,
    int quantity,
  ) async {
    try {
      final key =
          '${item.product.id}_${item.color ?? "null"}_${item.size ?? "null"}';
      if (quantity <= 0) {
        return removeFromCart(item);
      } else {
        await localDataSource.updateQuantity(key, quantity);

        final cartItemModel = item is CartItemModel
            ? item
            : CartItemModel.fromEntity(item);
        await remoteDataSource.updateCartItem(
          cartItemModel.copyWith(quantity: quantity),
        );
      }
      return const Right(unit);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Unit>> clearCart() async {
    try {
      await localDataSource.clearCart();
      await remoteDataSource.clearCart();
      return const Right(unit);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Unit>> clearSelectedCartItems() async {
    try {
      final items = await localDataSource.getCartItems();
      final itemsToDelete = items.where((item) => item.isSelected).toList();

      for (final item in itemsToDelete) {
        await removeFromCart(item);
      }
      return const Right(unit);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Unit>> updateCartItemDetails(
    CartItem item, {
    String? newColor,
    String? newSize,
  }) async {
    try {
      final oldKey =
          '${item.product.id}_${item.color ?? "null"}_${item.size ?? "null"}';
      final newKey =
          '${item.product.id}_${newColor ?? "null"}_${newSize ?? "null"}';

      if (oldKey == newKey) return const Right(unit);

      await removeFromCart(item);

      final existingItem = await localDataSource.getCartItem(newKey);
      if (existingItem != null) {
        await updateQuantity(
          existingItem,
          existingItem.quantity + item.quantity,
        );
      } else {
        final productModel = _toProductModel(item.product);
        final newItem = CartItemModel(
          productModel: productModel,
          quantity: item.quantity,
          color: newColor,
          size: newSize,
          isSelected: item.isSelected,
        );
        await localDataSource.addToCart(newItem);
        await remoteDataSource.addToCart(newItem);
      }

      return const Right(unit);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Unit>> updateCartItemSelection(
    CartItem item,
    bool isSelected,
  ) async {
    try {
      final cartItemModel = item is CartItemModel
          ? item
          : CartItemModel.fromEntity(item);
      final newItem = cartItemModel.copyWith(isSelected: isSelected);

      await localDataSource.addToCart(newItem);
      await remoteDataSource.updateCartItem(newItem);

      return const Right(unit);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Unit>> syncCart() async {
    try {
      final remoteItems = await remoteDataSource.getCartItems();
      await localDataSource.clearCart();

      for (final rawItem in remoteItems) {
        final productId = rawItem['productId'];
        if (productId != null) {
          final productResult = await productRepository.getProductById(
            (productId as num).toInt(),
          );

          await productResult.fold(
            (failure) async {}, // Skip if product can't be fetched
            (product) async {
              final productModel = _toProductModel(product);
              final item = CartItemModel(
                productModel: productModel,
                quantity: (rawItem['quantity'] as num?)?.toInt() ?? 1,
                color: rawItem['color'] as String?,
                size: rawItem['size'] as String?,
                isSelected: rawItem['isSelected'] as bool? ?? true,
              );
              await localDataSource.addToCart(item);
            },
          );
        }
      }
      return const Right(unit);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  ProductModel _toProductModel(Product product) {
    if (product is ProductModel) return product;

    return ProductModel(
      id: product.id,
      titleAr: product.titleAr,
      titleEn: product.titleEn,
      price: product.price,
      originalPrice: product.originalPrice,
      discountPercent: product.discountPercent,
      descriptionAr: product.descriptionAr,
      descriptionEn: product.descriptionEn,
      category: product.category,
      subcategory: product.subcategory,
      image: product.image,
      images: product.images,
      colors: product.colors,
      sizes: product.sizes,
      specificationsAr: product.specificationsAr,
      specificationsEn: product.specificationsEn,
      colorImages: product.colorImages,
      rating: RatingModel(
        rate: product.rating.rate,
        count: product.rating.count,
      ),
      reviews: product.reviews
          ?.map(
            (e) => ReviewModel(
              id: e.id,
              userName: e.userName,
              rating: e.rating,
              comment: e.comment,
              date: e.date,
            ),
          )
          .toList(),
    );
  }
}
