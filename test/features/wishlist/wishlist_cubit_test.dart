import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_ecommerce_app/core/error/failures.dart';
import 'package:flutter_ecommerce_app/core/usecase/usecase.dart';
import 'package:flutter_ecommerce_app/features/products/domain/entities/product.dart';
import 'package:flutter_ecommerce_app/features/wishlist/domain/usecases/get_wishlist_usecase.dart';
import 'package:flutter_ecommerce_app/features/wishlist/domain/usecases/sync_wishlist_usecase.dart';
import 'package:flutter_ecommerce_app/features/wishlist/domain/usecases/toggle_wishlist_usecase.dart';
import 'package:flutter_ecommerce_app/features/wishlist/presentation/cubit/wishlist_cubit.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockGetWishlistUseCase extends Mock implements GetWishlistUseCase {}

class MockToggleWishlistUseCase extends Mock implements ToggleWishlistUseCase {}

class MockSyncWishlistUseCase extends Mock implements SyncWishlistUseCase {}

void main() {
  late WishlistCubit cubit;
  late MockGetWishlistUseCase mockGetWishlistUseCase;
  late MockToggleWishlistUseCase mockToggleWishlistUseCase;
  late MockSyncWishlistUseCase mockSyncWishlistUseCase;

  final tProduct = Product(
    id: 1,
    titleAr: 'منتج تجريبي',
    titleEn: 'Test Product',
    price: 100,
    descriptionAr: 'وصف',
    descriptionEn: 'Description',
    category: 'electronics',
    image: 'image.jpg',
    rating: const Rating(rate: 4.5, count: 10),
  );

  setUp(() {
    mockGetWishlistUseCase = MockGetWishlistUseCase();
    mockToggleWishlistUseCase = MockToggleWishlistUseCase();
    mockSyncWishlistUseCase = MockSyncWishlistUseCase();
    cubit = WishlistCubit(
      getWishlistUseCase: mockGetWishlistUseCase,
      toggleWishlistUseCase: mockToggleWishlistUseCase,
      syncWishlistUseCase: mockSyncWishlistUseCase,
    );
    registerFallbackValue(ToggleWishlistParams(product: tProduct));
    registerFallbackValue(const NoParams());
  });

  tearDown(() {
    cubit.close();
  });

  group('WishlistCubit', () {
    test('initial state should be WishlistState()', () {
      expect(cubit.state, const WishlistState());
    });

    blocTest<WishlistCubit, WishlistState>(
      'loadWishlist emits loading and loaded on success',
      build: () {
        when(
          () => mockGetWishlistUseCase(any()),
        ).thenAnswer((_) async => Right([tProduct]));
        return cubit;
      },
      act: (cubit) => cubit.loadWishlist(),
      expect: () => [
        const WishlistState(status: WishlistStatus.loading),
        WishlistState(status: WishlistStatus.loaded, wishlist: [tProduct]),
      ],
    );

    blocTest<WishlistCubit, WishlistState>(
      'toggleWishlist performs optimistic update AND reverts on failure',
      build: () {
        when(
          () => mockToggleWishlistUseCase(any()),
        ).thenAnswer((_) async => const Left(ServerFailure('Error')));
        return cubit;
      },
      seed: () =>
          WishlistState(status: WishlistStatus.loaded, wishlist: [tProduct]),
      act: (cubit) => cubit.toggleWishlist(tProduct),
      expect: () => [
        const WishlistState(status: WishlistStatus.loaded, wishlist: []),
        WishlistState(
          status: WishlistStatus.error,
          wishlist: [tProduct],
          errorMessage: 'Error',
        ),
      ],
    );

    blocTest<WishlistCubit, WishlistState>(
      'toggleWishlist performs optimistic update and stays on success',
      build: () {
        when(
          () => mockToggleWishlistUseCase(any()),
        ).thenAnswer((_) async => const Right(unit));
        return cubit;
      },
      seed: () =>
          const WishlistState(status: WishlistStatus.loaded, wishlist: []),
      act: (cubit) => cubit.toggleWishlist(tProduct),
      expect: () => [
        WishlistState(status: WishlistStatus.loaded, wishlist: [tProduct]),
      ],
    );
  });
}
