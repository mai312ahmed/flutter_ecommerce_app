import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_ecommerce_app/core/error/failures.dart';
import 'package:flutter_ecommerce_app/core/usecase/usecase.dart';
import 'package:flutter_ecommerce_app/features/cart/domain/entities/cart_item.dart';
import 'package:flutter_ecommerce_app/features/cart/domain/usecases/add_to_cart_usecase.dart';
import 'package:flutter_ecommerce_app/features/cart/domain/usecases/clear_cart_usecase.dart';
import 'package:flutter_ecommerce_app/features/cart/domain/usecases/clear_selected_cart_items_usecase.dart';
import 'package:flutter_ecommerce_app/features/cart/domain/usecases/get_cart_items_usecase.dart';
import 'package:flutter_ecommerce_app/features/cart/domain/usecases/remove_from_cart_usecase.dart';
import 'package:flutter_ecommerce_app/features/cart/domain/usecases/update_cart_item_details_usecase.dart';
import 'package:flutter_ecommerce_app/features/cart/domain/usecases/update_cart_item_selection_usecase.dart';
import 'package:flutter_ecommerce_app/features/cart/domain/usecases/update_cart_item_usecase.dart';
import 'package:flutter_ecommerce_app/features/cart/presentation/cubit/cart_cubit.dart';
import 'package:flutter_ecommerce_app/features/coupons/domain/entities/coupon.dart';
import 'package:flutter_ecommerce_app/features/products/domain/entities/product.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockGetCartItemsUseCase extends Mock implements GetCartItemsUseCase {}

class MockAddToCartUseCase extends Mock implements AddToCartUseCase {}

class MockRemoveFromCartUseCase extends Mock implements RemoveFromCartUseCase {}

class MockUpdateCartItemUseCase extends Mock implements UpdateCartItemUseCase {}

class MockClearCartUseCase extends Mock implements ClearCartUseCase {}

class MockUpdateCartItemDetailsUseCase extends Mock
    implements UpdateCartItemDetailsUseCase {}

class MockUpdateCartItemSelectionUseCase extends Mock
    implements UpdateCartItemSelectionUseCase {}

class MockClearSelectedCartItemsUseCase extends Mock
    implements ClearSelectedCartItemsUseCase {}

final _testProduct = const Product(
  id: 1,
  titleAr: 'منتج تجريبي',
  titleEn: 'Test Product',
  price: 100.0,
  descriptionAr: 'منتج للاختبار',
  descriptionEn: 'A test product',
  category: 'categories.electronics',
  image: 'https://example.com/image.jpg',
  rating: Rating(rate: 4.5, count: 100),
);

final _testCartItem = CartItem(product: _testProduct, quantity: 2);

CartCubit _buildCubit({
  required MockGetCartItemsUseCase getCartItems,
  required MockAddToCartUseCase addToCart,
  required MockRemoveFromCartUseCase removeFromCart,
  required MockUpdateCartItemUseCase updateCartItem,
  required MockClearCartUseCase clearCart,
  required MockUpdateCartItemDetailsUseCase updateDetails,
  required MockUpdateCartItemSelectionUseCase updateSelection,
  required MockClearSelectedCartItemsUseCase clearSelected,
}) => CartCubit(
  getCartItems,
  addToCart,
  removeFromCart,
  updateCartItem,
  clearCart,
  updateDetails,
  updateSelection,
  clearSelected,
);

void main() {
  late MockGetCartItemsUseCase mockGetCartItems;
  late MockAddToCartUseCase mockAddToCart;
  late MockRemoveFromCartUseCase mockRemoveFromCart;
  late MockUpdateCartItemUseCase mockUpdateCartItem;
  late MockClearCartUseCase mockClearCart;
  late MockUpdateCartItemDetailsUseCase mockUpdateDetails;
  late MockUpdateCartItemSelectionUseCase mockUpdateSelection;
  late MockClearSelectedCartItemsUseCase mockClearSelected;

  setUp(() {
    mockGetCartItems = MockGetCartItemsUseCase();
    mockAddToCart = MockAddToCartUseCase();
    mockRemoveFromCart = MockRemoveFromCartUseCase();
    mockUpdateCartItem = MockUpdateCartItemUseCase();
    mockClearCart = MockClearCartUseCase();
    mockUpdateDetails = MockUpdateCartItemDetailsUseCase();
    mockUpdateSelection = MockUpdateCartItemSelectionUseCase();
    mockClearSelected = MockClearSelectedCartItemsUseCase();

    registerFallbackValue(const NoParams());
    registerFallbackValue(AddToCartParams(product: _testProduct));
    registerFallbackValue(_testCartItem);
    registerFallbackValue(
      UpdateCartItemParams(item: _testCartItem, quantity: 1),
    );
    registerFallbackValue(UpdateCartItemDetailsParams(item: _testCartItem));
    registerFallbackValue(
      UpdateCartItemSelectionParams(item: _testCartItem, isSelected: true),
    );
  });

  group('CartCubit - loadCart', () {
    blocTest<CartCubit, CartState>(
      'emits loading then loaded when use case succeeds',
      build: () {
        when(
          () => mockGetCartItems(any()),
        ).thenAnswer((_) async => Right([_testCartItem]));
        return _buildCubit(
          getCartItems: mockGetCartItems,
          addToCart: mockAddToCart,
          removeFromCart: mockRemoveFromCart,
          updateCartItem: mockUpdateCartItem,
          clearCart: mockClearCart,
          updateDetails: mockUpdateDetails,
          updateSelection: mockUpdateSelection,
          clearSelected: mockClearSelected,
        );
      },
      act: (cubit) => cubit.loadCart(),
      expect: () => [
        isA<CartState>().having((s) => s.status, 'status', CartStatus.loading),
        isA<CartState>()
            .having((s) => s.status, 'status', CartStatus.loaded)
            .having((s) => s.items.length, 'items.length', 1),
      ],
    );

    blocTest<CartCubit, CartState>(
      'emits loading then error when use case fails',
      build: () {
        when(
          () => mockGetCartItems(any()),
        ).thenAnswer((_) async => Left(CacheFailure()));
        return _buildCubit(
          getCartItems: mockGetCartItems,
          addToCart: mockAddToCart,
          removeFromCart: mockRemoveFromCart,
          updateCartItem: mockUpdateCartItem,
          clearCart: mockClearCart,
          updateDetails: mockUpdateDetails,
          updateSelection: mockUpdateSelection,
          clearSelected: mockClearSelected,
        );
      },
      act: (cubit) => cubit.loadCart(),
      expect: () => [
        isA<CartState>().having((s) => s.status, 'status', CartStatus.loading),
        isA<CartState>().having((s) => s.status, 'status', CartStatus.error),
      ],
    );
  });

  group('CartCubit - addToCart', () {
    blocTest<CartCubit, CartState>(
      'calls addToCartUseCase then reloads cart on success',
      build: () {
        when(
          () => mockAddToCart(any()),
        ).thenAnswer((_) async => const Right(unit));
        when(
          () => mockGetCartItems(any()),
        ).thenAnswer((_) async => Right([_testCartItem]));
        return _buildCubit(
          getCartItems: mockGetCartItems,
          addToCart: mockAddToCart,
          removeFromCart: mockRemoveFromCart,
          updateCartItem: mockUpdateCartItem,
          clearCart: mockClearCart,
          updateDetails: mockUpdateDetails,
          updateSelection: mockUpdateSelection,
          clearSelected: mockClearSelected,
        );
      },
      act: (cubit) => cubit.addToCart(_testProduct),
      verify: (_) {
        verify(() => mockAddToCart(any())).called(1);
        verify(() => mockGetCartItems(any())).called(1);
      },
    );
  });

  group('CartCubit - clearCart', () {
    blocTest<CartCubit, CartState>(
      'calls clearCartUseCase then reloads on success',
      build: () {
        when(
          () => mockClearCart(any()),
        ).thenAnswer((_) async => const Right(unit));
        when(
          () => mockGetCartItems(any()),
        ).thenAnswer((_) async => const Right([]));
        return _buildCubit(
          getCartItems: mockGetCartItems,
          addToCart: mockAddToCart,
          removeFromCart: mockRemoveFromCart,
          updateCartItem: mockUpdateCartItem,
          clearCart: mockClearCart,
          updateDetails: mockUpdateDetails,
          updateSelection: mockUpdateSelection,
          clearSelected: mockClearSelected,
        );
      },
      act: (cubit) => cubit.clearCart(),
      verify: (_) {
        verify(() => mockClearCart(any())).called(1);
      },
    );
  });

  group('CartCubit - coupon logic', () {
    test('applyCoupon sets coupon in state when valid', () {
      when(
        () => mockGetCartItems(any()),
      ).thenAnswer((_) async => Right([_testCartItem]));
      final cubit = _buildCubit(
        getCartItems: mockGetCartItems,
        addToCart: mockAddToCart,
        removeFromCart: mockRemoveFromCart,
        updateCartItem: mockUpdateCartItem,
        clearCart: mockClearCart,
        updateDetails: mockUpdateDetails,
        updateSelection: mockUpdateSelection,
        clearSelected: mockClearSelected,
      );

      const coupon = Coupon(
        code: 'TEST10',
        description: '10% Off',
        discountType: CouponType.percentage,
        discountValue: 10,
        isActive: true,
      );

      cubit.applyCoupon(coupon);
      expect(cubit.state.appliedCoupon, equals(coupon));
    });

    test('applyCoupon fails when coupon is inactive', () {
      final cubit = _buildCubit(
        getCartItems: mockGetCartItems,
        addToCart: mockAddToCart,
        removeFromCart: mockRemoveFromCart,
        updateCartItem: mockUpdateCartItem,
        clearCart: mockClearCart,
        updateDetails: mockUpdateDetails,
        updateSelection: mockUpdateSelection,
        clearSelected: mockClearSelected,
      );

      const coupon = Coupon(
        code: 'INACTIVE',
        description: 'Inactive coupon',
        discountType: CouponType.percentage,
        discountValue: 10,
        isActive: false,
      );

      expect(
        cubit.stream,
        emitsInOrder([
          isA<CartState>().having(
            (s) => s.couponValidationMessage,
            'message',
            'cart.coupon_inactive',
          ),
          isA<CartState>().having(
            (s) => s.couponValidationMessage,
            'message',
            isNull,
          ),
        ]),
      );
      cubit.applyCoupon(coupon);
    });

    test('applyCoupon fails when coupon is expired', () {
      final cubit = _buildCubit(
        getCartItems: mockGetCartItems,
        addToCart: mockAddToCart,
        removeFromCart: mockRemoveFromCart,
        updateCartItem: mockUpdateCartItem,
        clearCart: mockClearCart,
        updateDetails: mockUpdateDetails,
        updateSelection: mockUpdateSelection,
        clearSelected: mockClearSelected,
      );

      final coupon = Coupon(
        code: 'EXPIRED',
        description: 'Expired coupon',
        discountType: CouponType.percentage,
        discountValue: 10,
        isActive: true,
        expiryDate: DateTime.now().subtract(const Duration(days: 1)),
      );

      expect(
        cubit.stream,
        emitsInOrder([
          isA<CartState>().having(
            (s) => s.couponValidationMessage,
            'message',
            'cart.coupon_expired',
          ),
          isA<CartState>().having(
            (s) => s.couponValidationMessage,
            'message',
            isNull,
          ),
        ]),
      );
      cubit.applyCoupon(coupon);
    });

    test(
      'applyCoupon with minOrderValue fails when subtotal is below minimum',
      () {
        when(
          () => mockGetCartItems(any()),
        ).thenAnswer((_) async => Right([_testCartItem]));
        final cubit = _buildCubit(
          getCartItems: mockGetCartItems,
          addToCart: mockAddToCart,
          removeFromCart: mockRemoveFromCart,
          updateCartItem: mockUpdateCartItem,
          clearCart: mockClearCart,
          updateDetails: mockUpdateDetails,
          updateSelection: mockUpdateSelection,
          clearSelected: mockClearSelected,
        );

        const coupon = Coupon(
          code: 'HIGHMIN',
          description: 'High minimum',
          discountType: CouponType.fixed,
          discountValue: 50,
          minOrderValue: 9999,
        );

        cubit.applyCoupon(coupon);
        expect(cubit.state.appliedCoupon, isNull);
      },
    );

    test('removeCoupon clears applied coupon', () {
      when(
        () => mockGetCartItems(any()),
      ).thenAnswer((_) async => Right([_testCartItem]));
      final cubit = _buildCubit(
        getCartItems: mockGetCartItems,
        addToCart: mockAddToCart,
        removeFromCart: mockRemoveFromCart,
        updateCartItem: mockUpdateCartItem,
        clearCart: mockClearCart,
        updateDetails: mockUpdateDetails,
        updateSelection: mockUpdateSelection,
        clearSelected: mockClearSelected,
      );

      const coupon = Coupon(
        code: 'TEST10',
        description: '10% Off',
        discountType: CouponType.percentage,
        discountValue: 10,
      );
      cubit.applyCoupon(coupon);
      cubit.removeCoupon();

      expect(cubit.state.appliedCoupon, isNull);
    });
  });
}
