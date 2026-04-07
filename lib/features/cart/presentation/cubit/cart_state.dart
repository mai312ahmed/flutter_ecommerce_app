part of 'cart_cubit.dart';

enum CartStatus { initial, loading, loaded, error }

class CartState extends Equatable {
  final CartStatus status;
  final List<CartItem> items;
  final String errorMessage;
  final String? couponValidationMessage;
  final Coupon? appliedCoupon;

  const CartState({
    this.status = CartStatus.initial,
    this.items = const [],
    this.errorMessage = '',
    this.couponValidationMessage,
    this.appliedCoupon,
  });

  double get subtotalAmount {
    return items.fold(0, (total, item) {
      if (item.isSelected) {
        return total + item.totalPrice;
      }
      return total;
    });
  }

  double get shippingCost {
    if (subtotalAmount == 0) return 0;

    if (appliedCoupon?.discountType == CouponType.freeShipping) {
      return 0;
    }

    return subtotalAmount > 200 ? 0 : 10;
  }

  double get totalAmount {
    double total = subtotalAmount;

    if (appliedCoupon != null) {
      double discountAmount = 0;

      double eligibleAmount = subtotalAmount;
      if (appliedCoupon!.applicableCategories != null &&
          appliedCoupon!.applicableCategories!.isNotEmpty) {
        eligibleAmount = items.fold(0, (sum, item) {
          if (item.isSelected &&
              appliedCoupon!.applicableCategories!.contains(
                item.product.category,
              )) {
            return sum + item.totalPrice;
          }
          return sum;
        });
      }

      if (eligibleAmount == 0 &&
          appliedCoupon!.discountType != CouponType.freeShipping) {
        return (total + shippingCost).clamp(0, double.infinity);
      }

      switch (appliedCoupon!.discountType) {
        case CouponType.percentage:
          discountAmount =
              eligibleAmount * (appliedCoupon!.discountValue / 100);
          if (appliedCoupon!.maxDiscount != null &&
              discountAmount > appliedCoupon!.maxDiscount!) {
            discountAmount = appliedCoupon!.maxDiscount!;
          }
          break;
        case CouponType.fixed:
          discountAmount = appliedCoupon!.discountValue;
          if (discountAmount > eligibleAmount) {
            discountAmount = eligibleAmount; // Cap at eligible amount?
          }
          break;
        case CouponType.freeShipping:
          discountAmount = 0;
          break;
      }

      total -= discountAmount;
    }

    return (total + shippingCost).clamp(0, double.infinity);
  }

  int get itemCount => items.fold(0, (count, item) => count + item.quantity);

  CartState copyWith({
    CartStatus? status,
    List<CartItem>? items,
    String? errorMessage,
    String? couponValidationMessage,
    Coupon? appliedCoupon,
    bool clearCoupon = false,
  }) {
    return CartState(
      status: status ?? this.status,
      items: items ?? this.items,
      errorMessage: errorMessage ?? this.errorMessage,
      couponValidationMessage:
          couponValidationMessage, // Allow setting to null implicitly if not provided, or explicitly? Wait, default is to keep same? No, message should be transient.
      appliedCoupon: clearCoupon ? null : (appliedCoupon ?? this.appliedCoupon),
    );
  }

  @override
  List<Object?> get props => [
    status,
    items,
    errorMessage,
    couponValidationMessage,
    appliedCoupon,
  ];
}
