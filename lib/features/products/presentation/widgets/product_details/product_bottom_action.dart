import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_ecommerce_app/core/utils/responsive_helper.dart';

class ProductBottomAction extends StatelessWidget {
  final double price;
  final VoidCallback onAddToCart;

  const ProductBottomAction({
    super.key,
    required this.price,
    required this.onAddToCart,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: ResponsiveHelper.padding(all: 16),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        boxShadow: [
          BoxShadow(
            color: Theme.of(context).shadowColor.withValues(alpha: 0.1),
            blurRadius: ResponsiveHelper.radius(10),
            offset: Offset(0, -ResponsiveHelper.height(5)),
          ),
        ],
      ),
      child: SafeArea(
        child: Row(
          children: [
            Expanded(
              flex: 2,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'product_details.total_price'.tr(),
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      fontSize: ResponsiveHelper.fontSize(12),
                    ),
                  ),
                  Text(
                    '${"common.currency".tr()} ${price.toStringAsFixed(2)}',
                    style: TextStyle(
                      fontSize: ResponsiveHelper.fontSize(20),
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).primaryColor,
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              flex: 3,
              child: ElevatedButton.icon(
                onPressed: onAddToCart,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Theme.of(context).primaryColor,
                  foregroundColor: Theme.of(context).colorScheme.onPrimary,
                  padding: ResponsiveHelper.padding(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(
                      ResponsiveHelper.radius(12),
                    ),
                  ),
                ),
                icon: Icon(
                  Icons.shopping_bag_outlined,
                  size: ResponsiveHelper.fontSize(20),
                ),
                label: Text(
                  'product_details.add_to_cart'.tr(),
                  style: TextStyle(
                    fontSize: ResponsiveHelper.fontSize(14),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
