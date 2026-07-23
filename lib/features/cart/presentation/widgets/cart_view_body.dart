import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_ecommerce_app/core/theme/app_colors_extension.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_ecommerce_app/core/di/injection.dart';
import 'package:flutter_ecommerce_app/core/utils/responsive_helper.dart';
import 'package:flutter_ecommerce_app/features/cart/domain/entities/cart_item.dart';
import 'package:flutter_ecommerce_app/features/cart/presentation/cubit/cart_cubit.dart';
import 'package:flutter_ecommerce_app/features/cart/presentation/widgets/cart_coupon_bubble.dart';
import 'package:flutter_ecommerce_app/features/cart/presentation/widgets/cart_edit_bottom_sheet.dart';
import 'package:flutter_ecommerce_app/features/cart/presentation/widgets/cart_item_widget.dart';
import 'package:flutter_ecommerce_app/features/cart/presentation/widgets/cart_summary_widget.dart';
import 'package:flutter_ecommerce_app/features/cart/presentation/widgets/coupons_bottom_sheet.dart';
import 'package:flutter_ecommerce_app/features/coupons/domain/entities/coupon.dart';
import 'package:flutter_ecommerce_app/features/coupons/presentation/cubit/coupon_cubit.dart';
import 'package:flutter_ecommerce_app/core/bloc/app_bloc.dart';

import 'package:flutter_ecommerce_app/features/cart/presentation/widgets/cart_shimmer.dart';

class CartViewBody extends StatelessWidget {
  const CartViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorsExtension = theme.extension<AppColorsExtension>();
    return MultiBlocListener(
      listeners: [
        BlocListener<CartCubit, CartState>(
          listenWhen: (previous, current) =>
              current.couponValidationMessage != null &&
              current.couponValidationMessage !=
                  previous.couponValidationMessage,
          listener: (context, state) {
            if (state.couponValidationMessage != null) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.couponValidationMessage!.tr()),
                  backgroundColor: colorsExtension?.warning ?? Colors.orange,
                ),
              );
            }
          },
        ),
        BlocListener<CartCubit, CartState>(
          listenWhen: (previous, current) =>
              previous.appliedCoupon != current.appliedCoupon,
          listener: (context, state) {
            if (state.appliedCoupon != null) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    'cart.coupon_applied'.tr(args: [state.appliedCoupon!.code]),
                  ),
                ),
              );
            }
          },
        ),
      ],
      child: BlocBuilder<CartCubit, CartState>(
        builder: (context, state) {
          if (state.status == CartStatus.loading) {
            return const CartShimmer();
          } else if (state.status == CartStatus.error) {
            return Center(
              child: Text(
                state.errorMessage.isEmpty
                    ? 'errors.general_error'.tr()
                    : state.errorMessage.tr(),
                textAlign: TextAlign.center,
              ),
            );
          } else if (state.items.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.shopping_cart_outlined,
                    size: ResponsiveHelper.width(64),
                    color: Theme.of(context).disabledColor,
                  ),
                  SizedBox(height: ResponsiveHelper.height(16)),
                  Text(
                    'cart.empty'.tr(),
                    style: TextStyle(
                      fontSize: ResponsiveHelper.fontSize(18),
                      color: Theme.of(context).disabledColor,
                    ),
                  ),
                ],
              ),
            );
          }

          return Column(
            children: [
              CartCouponBubble(
                state: state,
                onTap: () => _showCouponsBottomSheet(context),
                onRemove: () => context.read<CartCubit>().removeCoupon(),
              ),
              Expanded(
                child: ListView.builder(
                  padding: EdgeInsets.symmetric(
                    horizontal: ResponsiveHelper.width(20),
                    vertical: ResponsiveHelper.height(16),
                  ),
                  itemCount: state.items.length,
                  itemBuilder: (context, index) {
                    final item = state.items[index];
                    return Dismissible(
                      key: Key('${item.product.id}_${item.color}_${item.size}'),
                      direction: DismissDirection.endToStart,
                      background: Container(
                        margin: EdgeInsets.only(
                          bottom: ResponsiveHelper.height(16),
                        ),
                        decoration: BoxDecoration(
                          color: theme.colorScheme.error.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(
                            ResponsiveHelper.radius(16),
                          ),
                        ),
                        alignment: AlignmentDirectional.centerEnd,
                        padding: EdgeInsetsDirectional.only(
                          end: ResponsiveHelper.width(24),
                        ),
                        child: Icon(
                          Icons.delete_outline_rounded,
                          color: theme.colorScheme.error,
                          size: ResponsiveHelper.fontSize(28),
                        ),
                      ),
                      onDismissed: (direction) {
                        context.read<CartCubit>().removeFromCart(item);
                      },
                      child: CartItemWidget(
                        item: item,
                        onIncrement: () {
                          context.read<CartCubit>().updateQuantity(
                            item,
                            item.quantity + 1,
                          );
                        },
                        onDecrement: () => _handleDecrement(context, item),
                        onRemove: () {
                          context.read<CartCubit>().removeFromCart(item);
                        },
                        onTap: () => _showEditBottomSheet(context, item),
                        onSelectionChanged: (value) {
                          if (value != null) {
                            context.read<CartCubit>().toggleSelection(item);
                          }
                        },
                      ),
                    );
                  },
                ),
              ),
              CartSummaryWidget(
                state: state,
                onCheckout: () {
                  Navigator.pushNamed(context, '/checkout');
                },
              ),
            ],
          );
        },
      ),
    );
  }

  void _handleDecrement(BuildContext context, CartItem item) {
    final theme = Theme.of(context);
    if (item.quantity > 1) {
      context.read<CartCubit>().updateQuantity(item, item.quantity - 1);
    } else {
      showDialog(
        context: context,
        builder: (ctx) => AlertDialog(
          backgroundColor: Theme.of(context).cardColor,
          title: Text(
            'cart.remove_item_confirm'.tr(),
            style: Theme.of(context).textTheme.titleMedium,
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: Text('cart.cancel'.tr()),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(ctx);
                context.read<CartCubit>().removeFromCart(item);
              },
               style: TextButton.styleFrom(
                foregroundColor: theme.colorScheme.error,
              ),
              child: Text('cart.clear'.tr()),
            ),
          ],
        ),
      );
    }
  }

  Future<void> _showCouponsBottomSheet(BuildContext context) async {
    final result = await showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => BlocProvider(
        create: (context) =>
            sl<CouponCubit>()
              ..loadCoupons(context.read<AppBloc>().state.user?.id),
        child: const CouponsBottomSheet(),
      ),
    );

    if (result != null && result is Coupon && context.mounted) {
      final userId = context.read<AppBloc>().state.user?.id;
      context.read<CartCubit>().applyCoupon(result, userId: userId);
    }
  }

  void _showEditBottomSheet(BuildContext context, CartItem item) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => CartEditBottomSheet(item: item),
    );
  }
}
