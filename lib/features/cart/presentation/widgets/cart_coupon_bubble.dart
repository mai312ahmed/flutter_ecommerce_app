import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_ecommerce_app/core/utils/responsive_helper.dart';
import 'package:flutter_ecommerce_app/features/cart/presentation/cubit/cart_cubit.dart';

class CartCouponBubble extends StatelessWidget {
  final CartState state;
  final VoidCallback onTap;
  final VoidCallback onRemove;

  const CartCouponBubble({
    super.key,
    required this.state,
    required this.onTap,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    final isCouponApplied = state.appliedCoupon != null;
    return Container(
      margin: EdgeInsets.symmetric(
        vertical: ResponsiveHelper.height(12),
        horizontal: ResponsiveHelper.width(20),
      ),
      child: Center(
        child: GestureDetector(
          onTap: onTap,
          child: Container(
            padding: EdgeInsets.symmetric(
              horizontal: ResponsiveHelper.width(16),
              vertical: ResponsiveHelper.height(8),
            ),
            decoration: BoxDecoration(
              color: Theme.of(context).primaryColor.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(ResponsiveHelper.radius(24)),
              border: Border.all(
                color: Theme.of(context).primaryColor.withValues(alpha: 0.2),
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  isCouponApplied
                      ? Icons.check_circle_outline
                      : Icons.add_circle_outline,
                  color: Theme.of(context).primaryColor,
                  size: ResponsiveHelper.fontSize(20),
                ),
                SizedBox(width: ResponsiveHelper.width(8)),
                Text(
                  isCouponApplied
                      ? 'common.applied_code'.tr(
                          args: [state.appliedCoupon!.code],
                        )
                      : 'cart.add_coupon'.tr(),
                  style: TextStyle(
                    color: Theme.of(context).primaryColor,
                    fontWeight: FontWeight.bold,
                    fontSize: ResponsiveHelper.fontSize(14),
                  ),
                ),
                if (isCouponApplied) ...[
                  SizedBox(width: ResponsiveHelper.width(8)),
                  GestureDetector(
                    onTap: onRemove,
                    child: Icon(
                      Icons.close,
                      size: ResponsiveHelper.fontSize(18),
                      color: Theme.of(context).primaryColor,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
