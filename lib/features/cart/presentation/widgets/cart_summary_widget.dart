import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_ecommerce_app/core/theme/app_colors_extension.dart';
import 'package:flutter_ecommerce_app/core/utils/responsive_helper.dart';
import 'package:flutter_ecommerce_app/features/cart/presentation/cubit/cart_cubit.dart';
import 'package:flutter_ecommerce_app/features/coupons/domain/entities/coupon.dart';

class CartSummaryWidget extends StatefulWidget {
  final CartState state;
  final VoidCallback onCheckout;

  const CartSummaryWidget({
    super.key,
    required this.state,
    required this.onCheckout,
  });

  @override
  State<CartSummaryWidget> createState() => _CartSummaryWidgetState();
}

class _CartSummaryWidgetState extends State<CartSummaryWidget> {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorsExtension = theme.extension<AppColorsExtension>();
    final state = widget.state;
    final hasSelectedItems = state.items.any((item) => item.isSelected);
    final shippingCost = state.shippingCost;
    final shippingText = shippingCost == 0
        ? 'cart.free'.tr()
        : '${"common.currency".tr()} ${shippingCost.toStringAsFixed(2)}';

    return Container(
      padding: ResponsiveHelper.padding(horizontal: 20, vertical: 10),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        boxShadow: [
          BoxShadow(
            color: Theme.of(context).shadowColor.withValues(alpha: 0.1),
            blurRadius: ResponsiveHelper.width(10),
            offset: Offset(0, -ResponsiveHelper.height(5)),
          ),
        ],
      ),
      child: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AnimatedCrossFade(
              firstChild: Container(),
              secondChild: Column(
                children: [
                  _buildSummaryRow(
                    context,
                    'subtotal'.tr(),
                    '${"common.currency".tr()} ${state.subtotalAmount.toStringAsFixed(2)}',
                  ),
                  if (state.appliedCoupon != null &&
                      state.appliedCoupon!.discountType !=
                          CouponType.freeShipping)
                    _buildSummaryRow(
                      context,
                      () {
                        switch (state.appliedCoupon!.discountType) {
                          case CouponType.percentage:
                            return 'common.discount'.tr(
                              args: [
                                state.appliedCoupon!.discountValue
                                    .toStringAsFixed(0),
                              ],
                            );
                          case CouponType.fixed:
                            return 'common.discount_fixed'.tr(
                              args: [
                                '${"common.currency".tr()} ${state.appliedCoupon!.discountValue.toStringAsFixed(0)}',
                              ],
                            );
                          default:
                            return '';
                        }
                      }(),
                      '- ${"common.currency".tr()} ${(state.subtotalAmount - (state.totalAmount - shippingCost)).toStringAsFixed(2)}',
                      color: colorsExtension?.success ?? Colors.green,
                    ),
                  _buildSummaryRow(
                    context,
                    'shipping'.tr(),
                    shippingText,
                    color: shippingCost == 0 ? (colorsExtension?.success ?? Colors.green) : null,
                  ),
                  Divider(height: ResponsiveHelper.height(12)),
                ],
              ),
              crossFadeState: _isExpanded
                  ? CrossFadeState.showSecond
                  : CrossFadeState.showFirst,
              duration: const Duration(milliseconds: 300),
            ),

            SizedBox(height: ResponsiveHelper.height(3)),

            Row(
              children: [
                GestureDetector(
                  onTap: () {
                    setState(() {
                      _isExpanded = !_isExpanded;
                    });
                  },
                  child: Container(
                    color: Colors.transparent,
                    padding: EdgeInsetsDirectional.only(
                      end: ResponsiveHelper.width(16),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(
                              'cart.total'.tr(),
                              style: TextStyle(
                                fontSize: ResponsiveHelper.fontSize(14),
                                color: Theme.of(
                                  context,
                                ).textTheme.bodyMedium?.color,
                              ),
                            ),
                            SizedBox(width: ResponsiveHelper.width(4)),
                            Icon(
                              _isExpanded
                                  ? Icons.keyboard_arrow_up
                                  : Icons.keyboard_arrow_down,
                              size: ResponsiveHelper.width(18),
                              color: Theme.of(
                                context,
                              ).textTheme.bodyMedium?.color,
                            ),
                          ],
                        ),
                        Row(
                          textBaseline: TextBaseline.alphabetic,
                          crossAxisAlignment: CrossAxisAlignment.baseline,
                          children: [
                            Text(
                              '${"common.currency".tr()} ${state.totalAmount.toStringAsFixed(2)}',
                              style: TextStyle(
                                fontSize: ResponsiveHelper.fontSize(20),
                                fontWeight: FontWeight.bold,
                                color: Theme.of(context).primaryColor,
                              ),
                            ),
                            if ((state.subtotalAmount + state.shippingCost) -
                                    state.totalAmount >
                                0) ...[
                              SizedBox(width: ResponsiveHelper.width(8)),
                              Text(
                                '${"common.currency".tr()} ${(state.subtotalAmount + state.shippingCost).toStringAsFixed(2)}',
                                style: TextStyle(
                                  fontSize: ResponsiveHelper.fontSize(14),
                                  color: Theme.of(context).disabledColor,
                                  decoration: TextDecoration.lineThrough,
                                ),
                              ),
                            ],
                          ],
                        ),
                        if ((state.subtotalAmount + state.shippingCost) -
                                state.totalAmount >
                            0)
                          Text(
                            '${"cart.you_saved".tr()} ${"common.currency".tr()} ${((state.subtotalAmount + state.shippingCost) - state.totalAmount).toStringAsFixed(2)}',
                            style: TextStyle(
                              fontSize: ResponsiveHelper.fontSize(12),
                              color: Colors.green,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                      ],
                    ),
                  ),
                ),

                SizedBox(width: ResponsiveHelper.width(16)),

                Expanded(
                  flex: 2,
                  child: Stack(
                    clipBehavior: Clip.none,
                    alignment: Alignment.center,
                    children: [
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: hasSelectedItems
                              ? widget.onCheckout
                              : null,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: theme.primaryColor,
                            disabledBackgroundColor: theme.disabledColor,
                            foregroundColor: theme.colorScheme.onPrimary,
                            padding: ResponsiveHelper.padding(vertical: 14),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(
                                ResponsiveHelper.radius(12),
                              ),
                            ),
                          ),
                          child: Text(
                            'cart.checkout'.tr(),
                            style: TextStyle(
                              fontSize: ResponsiveHelper.fontSize(16),
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                      if (shippingCost == 0 &&
                          state.items.isNotEmpty &&
                          hasSelectedItems)
                        PositionedDirectional(
                          top: -ResponsiveHelper.height(10),
                          end: 0,
                          child: Container(
                            padding: ResponsiveHelper.padding(
                              horizontal: 10,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: colorsExtension?.success ?? const Color(0xFF66BB6A),
                              borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(
                                  ResponsiveHelper.radius(12),
                                ),
                                topRight: Radius.circular(
                                  ResponsiveHelper.radius(12),
                                ),
                                bottomLeft: Radius.circular(
                                  ResponsiveHelper.radius(12),
                                ),
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: (colorsExtension?.shadow ?? Colors.black)
                                      .withValues(alpha: 0.1),
                                  blurRadius: ResponsiveHelper.width(4),
                                  offset: Offset(0, ResponsiveHelper.height(2)),
                                ),
                              ],
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.local_shipping,
                                  color: theme.colorScheme.onPrimary,
                                  size: ResponsiveHelper.fontSize(14),
                                ),
                                SizedBox(width: ResponsiveHelper.width(4)),
                                Text(
                                  'cart.free'.tr(),
                                  style: TextStyle(
                                    color: theme.colorScheme.onPrimary,
                                    fontWeight: FontWeight.bold,
                                    fontSize: ResponsiveHelper.fontSize(11),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryRow(
    BuildContext context,
    String label,
    String value, {
    Color? color,
  }) {
    return Padding(
      padding: EdgeInsets.only(bottom: ResponsiveHelper.height(8)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: ResponsiveHelper.fontSize(14),
              color: Theme.of(context).textTheme.bodyMedium?.color,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: ResponsiveHelper.fontSize(14),
              fontWeight: FontWeight.w600,
              color: color ?? Theme.of(context).textTheme.bodyLarge?.color,
            ),
          ),
        ],
      ),
    );
  }
}
