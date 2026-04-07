import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_ecommerce_app/core/error/failures.dart';
import 'package:flutter_ecommerce_app/core/usecase/usecase.dart';
import 'package:flutter_ecommerce_app/features/cart/domain/entities/cart_item.dart';
import 'package:flutter_ecommerce_app/features/orders/domain/entities/order.dart';
import 'package:flutter_ecommerce_app/features/orders/domain/usecases/cancel_order_usecase.dart';
import 'package:flutter_ecommerce_app/features/orders/domain/usecases/get_orders_usecase.dart';
import 'package:flutter_ecommerce_app/features/orders/domain/usecases/place_order_usecase.dart';
import 'package:flutter_ecommerce_app/features/orders/domain/usecases/cancel_return_order_usecase.dart';
import 'package:flutter_ecommerce_app/features/orders/domain/usecases/return_order_usecase.dart';
import 'package:injectable/injectable.dart' hide Order;

part 'order_state.dart';

@injectable
class OrderCubit extends Cubit<OrderState> {
  final PlaceOrderUseCase placeOrderUseCase;
  final GetOrdersUseCase getOrdersUseCase;
  final CancelOrderUseCase cancelOrderUseCase;
  final ReturnOrderUseCase returnOrderUseCase;
  final CancelReturnOrderUseCase cancelReturnOrderUseCase;

  OrderCubit(
    this.placeOrderUseCase,
    this.getOrdersUseCase,
    this.cancelOrderUseCase,
    this.returnOrderUseCase,
    this.cancelReturnOrderUseCase,
  ) : super(const OrderState());

  Future<void> loadOrders() async {
    emit(state.copyWith(status: OrderLoadingStatus.loading));
    final result = await getOrdersUseCase(const NoParams());
    result.fold(
      (failure) => emit(
        state.copyWith(
          status: OrderLoadingStatus.error,
          errorMessage: 'orders.load_error',
        ),
      ),
      (orders) => emit(
        state.copyWith(status: OrderLoadingStatus.loaded, orders: orders),
      ),
    );
  }

  Future<void> placeOrder({
    required List<CartItem> items,
    required double totalAmount,
    required double priceBeforeDiscount,
    required bool isFreeShipping,
    required double deliveryFee,
    required String shippingAddress,
    required String paymentMethod,
  }) async {
    emit(state.copyWith(status: OrderLoadingStatus.placingOrder));
    final result = await placeOrderUseCase(
      PlaceOrderParams(
        items: items,
        totalAmount: totalAmount,
        priceBeforeDiscount: priceBeforeDiscount,
        isFreeShipping: isFreeShipping,
        deliveryFee: deliveryFee,
        shippingAddress: shippingAddress,
        paymentMethod: paymentMethod,
      ),
    );
    result.fold(
      (failure) {
        if (failure is OutOfStockFailure) {
          emit(
            state.copyWith(
              status: OrderLoadingStatus.outOfStock,
              errorMessage: failure.message,
            ),
          );
        } else {
          emit(
            state.copyWith(
              status: OrderLoadingStatus.error,
              errorMessage: 'orders.place_error',
            ),
          );
        }
      },
      (order) {
        emit(
          state.copyWith(
            status: OrderLoadingStatus.orderPlaced,
            orders: [order, ...state.orders],
          ),
        );
      },
    );
  }

  Future<void> cancelOrder(String orderId) async {
    emit(state.copyWith(status: OrderLoadingStatus.loading));
    final result = await cancelOrderUseCase(orderId);
    result.fold(
      (failure) {
        emit(
          state.copyWith(
            status: OrderLoadingStatus.error,
            errorMessage: 'orders.cancel_error',
          ),
        );
      },
      (_) {
        loadOrders();
      },
    );
  }

  Future<void> returnOrder(String orderId) async {
    emit(state.copyWith(status: OrderLoadingStatus.returningOrder));
    final result = await returnOrderUseCase(orderId);
    result.fold(
      (failure) {
        emit(
          state.copyWith(
            status: OrderLoadingStatus.error,
            errorMessage: 'orders.return_error',
          ),
        );
      },
      (_) {
        loadOrders();
      },
    );
  }

  Future<void> cancelReturnOrder(String orderId) async {
    emit(state.copyWith(status: OrderLoadingStatus.cancellingReturn));
    final result = await cancelReturnOrderUseCase(orderId);
    result.fold(
      (failure) {
        emit(
          state.copyWith(
            status: OrderLoadingStatus.error,
            errorMessage: 'orders.cancel_return_error',
          ),
        );
      },
      (_) {
        loadOrders();
      },
    );
  }

  void resetOrderPlacedStatus() {
    emit(state.copyWith(status: OrderLoadingStatus.loaded));
  }
}
