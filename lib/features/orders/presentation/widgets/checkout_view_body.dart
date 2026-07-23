import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_ecommerce_app/core/theme/app_colors_extension.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_ecommerce_app/core/router/app_router.dart';
import 'package:flutter_ecommerce_app/core/utils/responsive_helper.dart';
import 'package:flutter_ecommerce_app/features/address/domain/entities/address.dart';
import 'package:flutter_ecommerce_app/features/address/presentation/cubit/address_cubit.dart';
import 'package:flutter_ecommerce_app/features/cart/presentation/cubit/cart_cubit.dart';
import 'package:flutter_ecommerce_app/features/orders/presentation/cubit/checkout/checkout_cubit.dart';
import 'package:flutter_ecommerce_app/features/orders/presentation/cubit/order_cubit.dart';
import 'package:flutter_ecommerce_app/features/orders/presentation/widgets/checkout/address_selection_widget.dart';
import 'package:flutter_ecommerce_app/features/orders/presentation/widgets/checkout/order_summary_widget.dart';
import 'package:flutter_ecommerce_app/features/orders/presentation/widgets/checkout/payment_method_selection_widget.dart';
import 'package:flutter_ecommerce_app/features/orders/presentation/widgets/checkout/place_order_button.dart';
import 'package:flutter_ecommerce_app/features/coupons/presentation/cubit/coupon_cubit.dart';
import 'package:flutter_ecommerce_app/features/wallet/presentation/cubit/wallet_cubit.dart';
import 'package:flutter_ecommerce_app/core/bloc/app_bloc.dart';
import 'package:flutter_ecommerce_app/features/wallet/presentation/cubit/wallet_state.dart';

import 'package:flutter_ecommerce_app/features/orders/presentation/widgets/checkout_shimmer.dart';

class CheckoutViewBody extends StatelessWidget {
  const CheckoutViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocListener(
      listeners: [
        BlocListener<OrderCubit, OrderState>(
          listener: (context, state) {
            if (state.status == OrderLoadingStatus.orderPlaced) {
              _handleOrderSuccess(context);
            } else if (state.status == OrderLoadingStatus.outOfStock) {
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: Text(
                    'checkout.out_of_stock_title'.tr(),
                    style: TextStyle(
                      color: Theme.of(context).extension<AppColorsExtension>()?.warning ?? Colors.orange,
                    ),
                  ),
                  content: Text(
                    'checkout.out_of_stock_message'.tr(
                      args: [state.errorMessage],
                    ),
                  ),
                  actions: [
                    TextButton(
                      onPressed: () {
                        Navigator.pop(context);
                        context.read<OrderCubit>().resetOrderPlacedStatus();
                        // Optional: Refresh cart or handle removed items here
                      },
                      child: Text('checkout.continue_shopping'.tr()),
                    ),
                  ],
                ),
              );
            } else if (state.status == OrderLoadingStatus.error) {
              _showError(context, state.errorMessage);
            }
          },
        ),
        BlocListener<AddressCubit, AddressState>(
          listener: (context, state) {
            if (state.status == AddressStatus.loaded) {
              context.read<CheckoutCubit>().selectDefaultAddress(
                state.addresses,
              );
            }
          },
        ),
      ],
      child: BlocBuilder<AddressCubit, AddressState>(
        builder: (context, addressState) {
          return BlocBuilder<WalletCubit, WalletState>(
            builder: (context, walletState) {
              if (addressState.status == AddressStatus.loading ||
                  walletState.status == WalletStatus.loading) {
                return const CheckoutShimmer();
              }
              return BlocBuilder<CheckoutCubit, CheckoutState>(
                builder: (context, state) {
                  return SingleChildScrollView(
                    padding: ResponsiveHelper.padding(all: 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        AddressSelectionWidget(
                          selectedAddress: state.selectedAddress,
                          onSelectAddress: () => _selectAddress(context),
                        ),
                        SizedBox(height: ResponsiveHelper.height(16)),

                        BlocBuilder<WalletCubit, WalletState>(
                          builder: (context, walletState) {
                            return PaymentMethodSelectionWidget(
                              selectedPaymentMethod: state.paymentMethod,
                              walletBalance: walletState.balance,
                              onMethodChanged: (value) {
                                if (value != null) {
                                  context
                                      .read<CheckoutCubit>()
                                      .updatePaymentMethod(value);
                                }
                              },
                            );
                          },
                        ),
                        SizedBox(height: ResponsiveHelper.height(16)),

                        BlocBuilder<CartCubit, CartState>(
                          builder: (context, cartState) {
                            final selectedItems = cartState.items
                                .where((i) => i.isSelected)
                                .toList();
                            final subtotal = cartState.subtotalAmount;
                            final shipping = cartState.shippingCost;
                            final total = cartState.totalAmount;
                            final discount = (subtotal + shipping) - total;

                            return OrderSummaryWidget(
                              selectedItems: selectedItems,
                              subtotal: subtotal,
                              shipping: shipping,
                              total: total,
                              discount: discount,
                              appliedCouponCode: cartState.appliedCoupon?.code,
                            );
                          },
                        ),
                        SizedBox(height: ResponsiveHelper.height(16)),

                        PlaceOrderButton(
                          isLoading: state.isPaymentProcessing,
                          onPressed: () => _handlePlaceOrder(context, state),
                        ),
                      ],
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }

  Future<void> _selectAddress(BuildContext context) async {
    final result = await Navigator.pushNamed(
      context,
      AppRouter.addresses,
      arguments: true, // isSelectionMode = true
    );
    if (result != null && result is Address && context.mounted) {
      context.read<CheckoutCubit>().selectAddress(result);
    }
  }

  void _handleOrderSuccess(BuildContext context) {
    final cartState = context.read<CartCubit>().state;
    final userId = context.read<AppBloc>().state.user?.id;

    if (cartState.appliedCoupon != null && userId != null) {
      try {
        context.read<CouponCubit>().useCoupon(
          cartState.appliedCoupon!.code,
          userId,
        );
      } catch (e) {
        // CouponCubit might not be available in this specific context route
        debugPrint('Could not read CouponCubit in CheckoutViewBody: $e');
      }
    }

    context.read<CartCubit>().removeSelectedItems();
    context.read<CartCubit>().removeCoupon();
    Navigator.pushReplacementNamed(context, AppRouter.orderConfirmation);
  }

  void _showError(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Theme.of(context).colorScheme.error,
      ),
    );
  }

  Future<void> _handlePlaceOrder(
    BuildContext context,
    CheckoutState checkoutState,
  ) async {
    if (checkoutState.selectedAddress == null) {
      _showError(context, 'checkout.errors.enter_address'.tr());
      return;
    }

    final cartState = context.read<CartCubit>().state;
    final selectedItems = cartState.items
        .where((item) => item.isSelected)
        .toList();

    if (selectedItems.isEmpty) {
      _showError(context, 'checkout.errors.cart_empty'.tr());
      return;
    }

    // Verify stock BEFORE processing Stripe or Wallet payment
    final outOfStockProduct = await context.read<OrderCubit>().checkStock(selectedItems);
    if (!context.mounted) return;
    if (outOfStockProduct != null) {
      _showError(
        context,
        'checkout.out_of_stock_message'.tr(args: [outOfStockProduct]),
      );
      return;
    }

    bool paymentSuccess = true;
    final checkoutCubit = context.read<CheckoutCubit>();

    if (checkoutState.paymentMethod == 'credit_card') {
      final userId = context.read<AppBloc>().state.user?.id;
      paymentSuccess = await checkoutCubit.processStripePayment(
        cartState.totalAmount,
        metadata: {
          'type': 'order_payment',
          if (userId != null) 'user_id': userId,
        },
      );
    } else if (checkoutState.paymentMethod == 'wallet') {
      final walletCubit = context.read<WalletCubit>();
      if (walletCubit.state.balance < cartState.totalAmount) {
        _showError(context, 'payment.insufficient_balance'.tr());
        return;
      }

      await walletCubit.pay(cartState.totalAmount);

      if (!context.mounted) return;

      if (walletCubit.state.status == WalletStatus.error) {
        _showError(
          context,
          walletCubit.state.errorMessage ?? 'Wallet payment failed',
        );
        return;
      }

      paymentSuccess = true;
    }

    if (!context.mounted) return;

    if (paymentSuccess) {
      final addressStr =
          '${checkoutState.selectedAddress!.name}: ${checkoutState.selectedAddress!.street}, ${checkoutState.selectedAddress!.city}';

      final priceBeforeDiscount =
          selectedItems.fold<double>(
            0,
            (sum, item) => sum + (item.product.price * item.quantity),
          ) +
          cartState.shippingCost;

      context.read<OrderCubit>().placeOrder(
        items: selectedItems,
        totalAmount: cartState.totalAmount,
        priceBeforeDiscount: priceBeforeDiscount,
        isFreeShipping: cartState.shippingCost == 0,
        deliveryFee: cartState.shippingCost,
        shippingAddress: addressStr,
        paymentMethod: checkoutState.paymentMethod,
      );
    } else {
      _showError(
        context,
        checkoutState.errorMessage ?? 'Payment failed or cancelled',
      );
    }
  }
}
