import 'package:dartz/dartz.dart' hide Order;
import 'package:flutter_ecommerce_app/core/usecase/usecase.dart';
import 'package:flutter_ecommerce_app/features/orders/domain/entities/order.dart';
import 'package:flutter_ecommerce_app/features/orders/domain/usecases/cancel_order_usecase.dart';
import 'package:flutter_ecommerce_app/features/orders/domain/usecases/get_orders_usecase.dart';
import 'package:flutter_ecommerce_app/features/orders/domain/usecases/place_order_usecase.dart';
import 'package:flutter_ecommerce_app/features/orders/domain/usecases/return_order_usecase.dart';
import 'package:flutter_ecommerce_app/features/orders/domain/usecases/cancel_return_order_usecase.dart';
import 'package:flutter_ecommerce_app/features/orders/presentation/cubit/order_cubit.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:bloc_test/bloc_test.dart';

class MockPlaceOrderUseCase extends Mock implements PlaceOrderUseCase {}

class MockGetOrdersUseCase extends Mock implements GetOrdersUseCase {}

class MockCancelOrderUseCase extends Mock implements CancelOrderUseCase {}

class MockReturnOrderUseCase extends Mock implements ReturnOrderUseCase {}

class MockCancelReturnOrderUseCase extends Mock
    implements CancelReturnOrderUseCase {}

void main() {
  late OrderCubit cubit;
  late MockPlaceOrderUseCase mockPlaceOrderUseCase;
  late MockGetOrdersUseCase mockGetOrdersUseCase;
  late MockCancelOrderUseCase mockCancelOrderUseCase;
  late MockReturnOrderUseCase mockReturnOrderUseCase;
  late MockCancelReturnOrderUseCase mockCancelReturnOrderUseCase;

  final tOrder = Order(
    id: '1',
    userId: 'user1',
    date: DateTime.now(),
    finalPrice: 100,
    priceBeforeDiscount: 120,
    isFreeShipping: false,
    deliveryFee: 10.0,
    status: OrderStatus.received,
    items: const [],
    productIds: const [],
    quantities: const [],
    shippingAddress: 'Address',
    paymentMethod: 'Stripe',
  );

  setUp(() {
    mockPlaceOrderUseCase = MockPlaceOrderUseCase();
    mockGetOrdersUseCase = MockGetOrdersUseCase();
    mockCancelOrderUseCase = MockCancelOrderUseCase();
    mockReturnOrderUseCase = MockReturnOrderUseCase();
    mockCancelReturnOrderUseCase = MockCancelReturnOrderUseCase();

    cubit = OrderCubit(
      mockPlaceOrderUseCase,
      mockGetOrdersUseCase,
      mockCancelOrderUseCase,
      mockReturnOrderUseCase,
      mockCancelReturnOrderUseCase,
    );

    registerFallbackValue(const NoParams());
    registerFallbackValue(
      const PlaceOrderParams(
        items: [],
        totalAmount: 0,
        priceBeforeDiscount: 0,
        isFreeShipping: false,
        deliveryFee: 0,
        shippingAddress: '',
        paymentMethod: '',
      ),
    );
  });

  tearDown(() {
    cubit.close();
  });

  group('OrderCubit', () {
    test('initial state should be OrderState()', () {
      expect(cubit.state, const OrderState());
    });

    blocTest<OrderCubit, OrderState>(
      'loadOrders emits [loading, loaded] on success',
      build: () {
        when(
          () => mockGetOrdersUseCase(any()),
        ).thenAnswer((_) async => Right([tOrder]));
        return cubit;
      },
      act: (cubit) => cubit.loadOrders(),
      expect: () => [
        const OrderState(status: OrderLoadingStatus.loading),
        OrderState(status: OrderLoadingStatus.loaded, orders: [tOrder]),
      ],
    );

    blocTest<OrderCubit, OrderState>(
      'placeOrder emits [placingOrder, orderPlaced] on success',
      build: () {
        when(
          () => mockPlaceOrderUseCase(any()),
        ).thenAnswer((_) async => Right(tOrder));
        return cubit;
      },
      act: (cubit) => cubit.placeOrder(
        items: const [],
        totalAmount: 100,
        priceBeforeDiscount: 120,
        isFreeShipping: false,
        deliveryFee: 10.0,
        shippingAddress: 'Address',
        paymentMethod: 'Stripe',
      ),
      expect: () => [
        const OrderState(status: OrderLoadingStatus.placingOrder),
        OrderState(status: OrderLoadingStatus.orderPlaced, orders: [tOrder]),
      ],
    );

    blocTest<OrderCubit, OrderState>(
      'cancelOrder calls loadOrders on success',
      build: () {
        when(
          () => mockCancelOrderUseCase(any()),
        ).thenAnswer((_) async => const Right(null));
        when(
          () => mockGetOrdersUseCase(any()),
        ).thenAnswer((_) async => const Right([]));
        return cubit;
      },
      act: (cubit) => cubit.cancelOrder('1'),
      expect: () => [
        const OrderState(status: OrderLoadingStatus.loading),
        const OrderState(status: OrderLoadingStatus.loaded, orders: []),
      ],
    );
  });
}
