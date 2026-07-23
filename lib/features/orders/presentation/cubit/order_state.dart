part of 'order_cubit.dart';

enum OrderLoadingStatus {
  initial,
  loading,
  loaded,
  placingOrder,
  orderPlaced,
  returningOrder,
  cancellingReturn,
  outOfStock,
  error,
}

class OrderState extends Equatable {
  final OrderLoadingStatus status;
  final List<Order> orders;
  final String errorMessage;

  const OrderState({
    this.status = OrderLoadingStatus.initial,
    this.orders = const [],
    this.errorMessage = '',
  });
  
  OrderState copyWith({
    OrderLoadingStatus? status,
    List<Order>? orders,
    String? errorMessage,
  }) {
    return OrderState(
      status: status ?? this.status,
      orders: orders ?? this.orders,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object> get props => [status, orders, errorMessage];
}
