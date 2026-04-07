import 'package:flutter_ecommerce_app/core/usecase/usecase.dart';
import 'package:flutter_ecommerce_app/features/cart/domain/usecases/add_to_cart_usecase.dart';
import 'package:flutter_ecommerce_app/features/cart/domain/usecases/clear_cart_usecase.dart';
import 'package:flutter_ecommerce_app/features/cart/domain/usecases/get_cart_items_usecase.dart';
import 'package:flutter_ecommerce_app/features/cart/domain/usecases/remove_from_cart_usecase.dart';
import 'package:flutter_ecommerce_app/features/cart/domain/usecases/update_cart_item_usecase.dart';
import 'package:flutter_ecommerce_app/features/cart/domain/usecases/update_cart_item_details_usecase.dart';
import 'package:flutter_ecommerce_app/features/cart/domain/usecases/update_cart_item_selection_usecase.dart';
import 'package:flutter_ecommerce_app/features/cart/domain/usecases/clear_selected_cart_items_usecase.dart';
import 'package:flutter_ecommerce_app/features/products/domain/entities/product.dart';
import 'package:injectable/injectable.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_ecommerce_app/features/cart/domain/entities/cart_item.dart';
import 'package:flutter_ecommerce_app/features/coupons/domain/entities/coupon.dart';
import 'package:flutter/services.dart';
import '../../../../core/cubit/base_cubit.dart';

part 'cart_state.dart';

@injectable
class CartCubit extends BaseCubit<CartState> {
  final GetCartItemsUseCase getCartItemsUseCase;
  final AddToCartUseCase addToCartUseCase;
  final RemoveFromCartUseCase removeFromCartUseCase;
  final UpdateCartItemUseCase updateCartItemUseCase;
  final ClearCartUseCase clearCartUseCase;
  final UpdateCartItemDetailsUseCase updateCartItemDetailsUseCase;
  final UpdateCartItemSelectionUseCase updateCartItemSelectionUseCase;
  final ClearSelectedCartItemsUseCase clearSelectedCartItemsUseCase;

  CartCubit(
    this.getCartItemsUseCase,
    this.addToCartUseCase,
    this.removeFromCartUseCase,
    this.updateCartItemUseCase,
    this.clearCartUseCase,
    this.updateCartItemDetailsUseCase,
    this.updateCartItemSelectionUseCase,
    this.clearSelectedCartItemsUseCase,
  ) : super(const CartState());

  Future<void> loadCart() async {
    emit(state.copyWith(status: CartStatus.loading));
    final result = await getCartItemsUseCase(const NoParams());
    result.fold(
      (failure) => emit(
        state.copyWith(
          status: CartStatus.error,
          errorMessage: 'cart.load_error',
        ),
      ),
      (items) {
        double subtotal = items.fold(
          0,
          (total, item) => total + (item.isSelected ? item.totalPrice : 0),
        );

        String? validationMessage;
        bool shouldRemoveCoupon = false;

        if (state.appliedCoupon != null) {
          validationMessage = _validateCoupon(
            state.appliedCoupon!,
            items,
            subtotal,
          );
          if (validationMessage != null) {
            shouldRemoveCoupon = true;
          }
        }

        emit(
          state.copyWith(
            status: CartStatus.loaded,
            items: items,
            clearCoupon: shouldRemoveCoupon,
            couponValidationMessage: validationMessage,
          ),
        );

        if (validationMessage != null) {
          emit(state.copyWith(couponValidationMessage: null));
        }
      },
    );
  }

  Future<void> addToCart(Product product, {String? color, String? size}) async {
    HapticFeedback.lightImpact();
    final result = await addToCartUseCase(
      AddToCartParams(product: product, color: color, size: size),
    );
    result.fold(
      (failure) => emit(
        state.copyWith(
          status: CartStatus.error,
          errorMessage: 'cart.add_error',
        ),
      ),
      (products) => loadCart(),
    );
  }

  Future<void> removeFromCart(CartItem item) async {
    HapticFeedback.mediumImpact();
    final result = await removeFromCartUseCase(item);
    result.fold(
      (failure) => emit(
        state.copyWith(
          status: CartStatus.error,
          errorMessage: 'cart.remove_error',
        ),
      ),
      (products) => loadCart(),
    );
  }

  Future<void> updateQuantity(CartItem item, int quantity) async {
    final result = await updateCartItemUseCase(
      UpdateCartItemParams(item: item, quantity: quantity),
    );
    result.fold(
      (failure) => emit(
        state.copyWith(
          status: CartStatus.error,
          errorMessage: 'cart.update_quantity_error',
        ),
      ),
      (products) => loadCart(),
    );
  }

  Future<void> updateItemDetails(
    CartItem item, {
    String? newColor,
    String? newSize,
  }) async {
    if (newColor == item.color && newSize == item.size) return;

    final result = await updateCartItemDetailsUseCase(
      UpdateCartItemDetailsParams(
        item: item,
        newColor: newColor,
        newSize: newSize,
      ),
    );

    result.fold(
      (failure) => emit(
        state.copyWith(
          status: CartStatus.error,
          errorMessage: 'cart.update_details_error',
        ),
      ),
      (_) => loadCart(),
    );
  }

  Future<void> toggleSelection(CartItem item) async {
    final result = await updateCartItemSelectionUseCase(
      UpdateCartItemSelectionParams(item: item, isSelected: !item.isSelected),
    );
    result.fold(
      (failure) => emit(
        state.copyWith(
          status: CartStatus.error,
          errorMessage: 'cart.update_selection_error',
        ),
      ),
      (_) => loadCart(),
    );
  }

  Future<void> removeSelectedItems() async {
    final result = await clearSelectedCartItemsUseCase(const NoParams());
    result.fold(
      (failure) => emit(
        state.copyWith(
          status: CartStatus.error,
          errorMessage: 'cart.clear_selected_error',
        ),
      ),
      (_) => loadCart(),
    );
  }

  Future<void> clearCart() async {
    HapticFeedback.heavyImpact();
    final result = await clearCartUseCase(const NoParams());
    result.fold(
      (failure) => emit(
        state.copyWith(
          status: CartStatus.error,
          errorMessage: 'cart.clear_error',
        ),
      ),
      (_) => loadCart(),
    );
  }

  void applyCoupon(Coupon coupon, {String? userId}) {
    final validationMessage = _validateCoupon(
      coupon,
      state.items,
      state.subtotalAmount,
      userId,
      true, // isApplying
    );

    if (validationMessage != null) {
      emit(state.copyWith(couponValidationMessage: validationMessage));
      emit(state.copyWith(couponValidationMessage: null));
      return;
    }

    emit(state.copyWith(appliedCoupon: coupon));
  }

  String? _validateCoupon(
    Coupon coupon,
    List<CartItem> items,
    double subtotal, [
    String? userId,
    bool isApplying = false,
  ]) {
    if (!coupon.isActive) {
      return 'cart.coupon_inactive';
    }

    if (coupon.expiryDate != null &&
        coupon.expiryDate!.isBefore(DateTime.now())) {
      return 'cart.coupon_expired';
    }

    if (coupon.maxUsage != null && coupon.currentUsage >= coupon.maxUsage!) {
      return 'cart.coupon_max_usage_reached';
    }

    if (coupon.isSingleUsePerUser) {
      if (isApplying && userId == null) {
        return 'cart.coupon_login_required';
      }
      if (userId != null &&
          coupon.usedBy != null &&
          coupon.usedBy!.contains(userId)) {
        return 'cart.coupon_already_used';
      }
    }

    if (coupon.targetUsers != null && coupon.targetUsers!.isNotEmpty) {
      if (isApplying && userId == null) {
        return 'cart.coupon_login_required';
      }
      if (userId != null && !coupon.targetUsers!.contains(userId)) {
        return 'cart.coupon_not_for_you';
      }
    }

    if (coupon.discountType == CouponType.freeShipping && subtotal > 200) {
      return 'cart.shipping_already_free';
    }

    if (coupon.minOrderValue != null && subtotal < coupon.minOrderValue!) {
      return 'cart.coupon_min_order_error';
    }

    if (coupon.maxOrderValue != null && subtotal > coupon.maxOrderValue!) {
      return 'cart.coupon_max_order_error';
    }

    if (coupon.applicableCategories != null &&
        coupon.applicableCategories!.isNotEmpty) {
      final hasMatchingItems = items.any((item) {
        if (!item.isSelected) return false;
        final product = item.product;

        if (coupon.applicableCategories!.contains(product.category)) {
          return true;
        }

        if (product.subcategory != null &&
            coupon.applicableCategories!.contains(product.subcategory)) {
          return true;
        }

        return false;
      });

      if (!hasMatchingItems) {
        return 'cart.coupon_category_mismatch';
      }
    }

    return null;
  }

  void removeCoupon() {
    emit(state.copyWith(clearCoupon: true));
  }
}
