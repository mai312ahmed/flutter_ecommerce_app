import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_ecommerce_app/core/cubit/base_cubit.dart';
import 'package:flutter_ecommerce_app/core/usecase/usecase.dart';
import 'package:flutter_ecommerce_app/features/products/domain/entities/product.dart';
import 'package:flutter_ecommerce_app/features/products/domain/usecases/get_products_usecase.dart';
import 'package:flutter_ecommerce_app/features/products/domain/usecases/get_product_details_usecase.dart';
import 'package:flutter_ecommerce_app/features/products/domain/usecases/get_categories_usecase.dart';
import 'package:flutter_ecommerce_app/features/products/domain/usecases/clear_product_cache_usecase.dart';

part 'product_state.dart';

@injectable
class ProductCubit extends BaseCubit<ProductState> {
  final GetProductsUseCase _getProductsUseCase;
  final GetProductDetailsUseCase _getProductDetailsUseCase;
  final GetCategoriesUseCase _getCategoriesUseCase;
  final ClearProductCacheUseCase _clearProductCacheUseCase;

  ProductCubit(
    this._getProductsUseCase,
    this._getProductDetailsUseCase,
    this._getCategoriesUseCase,
    this._clearProductCacheUseCase,
  ) : super(const ProductState());

  Future<void> loadProducts({
    List<String>? categories,
    String? languageCode,
    bool isLoadMore = false,
  }) async {
    if (isLoadMore && state.hasReachedMax) return;

    if (!isLoadMore) {
      safeEmit(
        state.copyWith(
          status: ProductStatus.loading,
          products: [],
          currentPage: 1,
          hasReachedMax: false,
          selectedCategory: categories?.isNotEmpty == true ? categories!.first : null,
        ),
      );
    }

    final int nextPage = isLoadMore ? state.currentPage + 1 : 1;
    const int limit = 10;

    final result = await _getProductsUseCase(
      GetProductsParams(
        categories: categories,
        languageCode: languageCode,
        page: nextPage,
        limit: limit,
      ),
    );

    result.fold(
      (failure) => safeEmit(
        state.copyWith(
          status: ProductStatus.error,
          errorMessage: failure.message,
        ),
      ),
      (newProducts) {
        final List<Product> allProducts = isLoadMore
            ? [...state.products, ...newProducts]
            : newProducts;

        safeEmit(
          state.copyWith(
            status: ProductStatus.loaded,
            products: allProducts,
            currentPage: nextPage,
            hasReachedMax: newProducts.length < limit,
          ),
        );
      },
    );
  }

  Future<void> loadCategories() async {
    safeEmit(state.copyWith(categoryStatus: ProductStatus.loading));
    
    final result = await _getCategoriesUseCase(NoParams());

    result.fold(
      (failure) => safeEmit(state.copyWith(categoryStatus: ProductStatus.error)),
      (categories) => safeEmit(
        state.copyWith(
          categories: categories,
          categoryStatus: ProductStatus.loaded,
        ),
      ),
    );
  }

  void setHeaderSlivers(List<Widget> slivers) {
    safeEmit(state.copyWith(headerSlivers: slivers));
  }

  Future<void> clearCache() async {
    await _clearProductCacheUseCase(NoParams());
  }

  Future<void> loadProductById(int id) async {
    safeEmit(state.copyWith(status: ProductStatus.loadingSingle));
    
    final result = await _getProductDetailsUseCase(id);

    result.fold(
      (failure) => safeEmit(
        state.copyWith(
          status: ProductStatus.error,
          errorMessage: failure.message,
        ),
      ),
      (product) => safeEmit(
        state.copyWith(
          status: ProductStatus.loaded, 
          products: [product],
        ),
      ),
    );
  }
}
