import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_ecommerce_app/core/error/failures.dart';
import 'package:flutter_ecommerce_app/core/usecase/usecase.dart';
import 'package:flutter_ecommerce_app/features/products/domain/entities/product.dart';

import 'package:flutter_ecommerce_app/features/products/domain/usecases/get_categories_usecase.dart';
import 'package:flutter_ecommerce_app/features/products/domain/usecases/get_product_details_usecase.dart';
import 'package:flutter_ecommerce_app/features/products/domain/usecases/get_products_usecase.dart';
import 'package:flutter_ecommerce_app/features/products/domain/usecases/clear_product_cache_usecase.dart';
import 'package:flutter_ecommerce_app/features/products/presentation/cubit/product_cubit.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockGetProductsUseCase extends Mock implements GetProductsUseCase {}

class MockGetProductDetailsUseCase extends Mock
    implements GetProductDetailsUseCase {}

class MockGetCategoriesUseCase extends Mock implements GetCategoriesUseCase {}

class MockClearProductCacheUseCase extends Mock
    implements ClearProductCacheUseCase {}

Product _makeProduct(int id) => Product(
  id: id,
  titleAr: 'منتج $id',
  titleEn: 'Product $id',
  price: 50.0,
  descriptionAr: 'وصف $id',
  descriptionEn: 'Description $id',
  category: 'categories.electronics',
  image: 'https://example.com/$id.jpg',
  rating: const Rating(rate: 4.0, count: 50),
);

void main() {
  late MockGetProductsUseCase mockGetProducts;
  late MockGetProductDetailsUseCase mockGetProductDetails;
  late MockGetCategoriesUseCase mockGetCategories;
  late MockClearProductCacheUseCase mockClearProductCache;

  setUp(() {
    mockGetProducts = MockGetProductsUseCase();
    mockGetProductDetails = MockGetProductDetailsUseCase();
    mockGetCategories = MockGetCategoriesUseCase();
    mockClearProductCache = MockClearProductCacheUseCase();
    registerFallbackValue(GetProductsParams(page: 1, limit: 10));
    registerFallbackValue(const NoParams());
  });

  ProductCubit buildCubit() => ProductCubit(
    mockGetProducts,
    mockGetProductDetails,
    mockGetCategories,
    mockClearProductCache,
  );

  group('ProductCubit - loadProducts', () {
    blocTest<ProductCubit, ProductState>(
      'emits loading then loaded with products on success',
      build: () {
        when(
          () => mockGetProducts(any()),
        ).thenAnswer((_) async => Right([_makeProduct(1), _makeProduct(2)]));
        return buildCubit();
      },
      act: (cubit) => cubit.loadProducts(),
      expect: () => [
        isA<ProductState>().having(
          (s) => s.status,
          'status',
          ProductStatus.loading,
        ),
        isA<ProductState>()
            .having((s) => s.status, 'status', ProductStatus.loaded)
            .having((s) => s.products.length, 'products.length', 2),
      ],
    );

    blocTest<ProductCubit, ProductState>(
      'emits loading then error on failure',
      build: () {
        when(
          () => mockGetProducts(any()),
        ).thenAnswer((_) async => Left(ServerFailure()));
        return buildCubit();
      },
      act: (cubit) => cubit.loadProducts(),
      expect: () => [
        isA<ProductState>().having(
          (s) => s.status,
          'status',
          ProductStatus.loading,
        ),
        isA<ProductState>().having(
          (s) => s.status,
          'status',
          ProductStatus.error,
        ),
      ],
    );

    blocTest<ProductCubit, ProductState>(
      'sets hasReachedMax=true when fewer products than limit returned',
      build: () {
        when(
          () => mockGetProducts(any()),
        ).thenAnswer((_) async => Right([_makeProduct(1)]));
        return buildCubit();
      },
      act: (cubit) => cubit.loadProducts(),
      expect: () => [
        isA<ProductState>(),
        isA<ProductState>().having(
          (s) => s.hasReachedMax,
          'hasReachedMax',
          true,
        ),
      ],
    );

    blocTest<ProductCubit, ProductState>(
      'appends products when isLoadMore=true',
      build: () {
        when(() => mockGetProducts(any())).thenAnswer(
          (_) async => Right(List.generate(10, (i) => _makeProduct(i + 1))),
        );
        return buildCubit();
      },
      seed: () => const ProductState(
        status: ProductStatus.loaded,
        products: [],
        currentPage: 1,
      ),
      act: (cubit) => cubit.loadProducts(isLoadMore: true),
      expect: () => [
        isA<ProductState>().having(
          (s) => s.products.length,
          'products.length',
          10,
        ),
      ],
    );
  });

  group('ProductCubit - loadCategories', () {
    blocTest<ProductCubit, ProductState>(
      'emits loaded categories on success',
      build: () {
        when(
          () => mockGetCategories(any()),
        ).thenAnswer((_) async => const Right(['electronics', 'clothing']));
        return buildCubit();
      },
      act: (cubit) => cubit.loadCategories(),
      expect: () => [
        isA<ProductState>().having(
          (s) => s.categoryStatus,
          'categoryStatus',
          ProductStatus.loading,
        ),
        isA<ProductState>()
            .having(
              (s) => s.categoryStatus,
              'categoryStatus',
              ProductStatus.loaded,
            )
            .having((s) => s.categories.length, 'categories.length', 2),
      ],
    );

    blocTest<ProductCubit, ProductState>(
      'emits error categoryStatus on failure',
      build: () {
        when(
          () => mockGetCategories(any()),
        ).thenAnswer((_) async => Left(ServerFailure()));
        return buildCubit();
      },
      act: (cubit) => cubit.loadCategories(),
      expect: () => [
        isA<ProductState>().having(
          (s) => s.categoryStatus,
          'categoryStatus',
          ProductStatus.loading,
        ),
        isA<ProductState>().having(
          (s) => s.categoryStatus,
          'categoryStatus',
          ProductStatus.error,
        ),
      ],
    );
  });
}
