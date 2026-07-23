import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors_extension.dart';
import '../../../../core/utils/responsive_helper.dart';

class OrderSummaryCard extends StatelessWidget {
  final double finalPrice;

  const OrderSummaryCard({super.key, required this.finalPrice});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorsExtension = theme.extension<AppColorsExtension>();
    return Container(
      width: double.infinity,
      padding: ResponsiveHelper.padding(all: 16),
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(ResponsiveHelper.radius(12)),
        boxShadow: [
          BoxShadow(
            color: (colorsExtension?.shadow ?? Colors.black).withValues(alpha: 0.05),
            blurRadius: ResponsiveHelper.radius(10),
            offset: Offset(0, ResponsiveHelper.height(4)),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'summary'.tr(),
            style: TextStyle(
              fontSize: ResponsiveHelper.fontSize(16),
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: ResponsiveHelper.height(16)),
          _buildSummaryRow(
            context,
            'subtotal'.tr(),
            '\$${finalPrice.toStringAsFixed(2)}',
          ),
          SizedBox(height: ResponsiveHelper.height(8)),
          _buildSummaryRow(context, 'shipping'.tr(), 'coupons.free_ship'.tr()),
          Divider(height: ResponsiveHelper.height(24)),
          _buildSummaryRow(
            context,
            'total'.tr(),
            '\$${finalPrice.toStringAsFixed(2)}',
            isTotal: true,
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryRow(
    BuildContext context,
    String label,
    String value, {
    bool isTotal = false,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            color: isTotal
                ? Theme.of(context).textTheme.titleLarge?.color
                : Theme.of(context).textTheme.bodySmall?.color,
            fontSize: ResponsiveHelper.fontSize(isTotal ? 16 : 14),
            fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            color: isTotal
                ? Theme.of(context).textTheme.titleLarge?.color
                : Theme.of(context).textTheme.bodyLarge?.color,
            fontSize: ResponsiveHelper.fontSize(isTotal ? 18 : 14),
            fontWeight: isTotal ? FontWeight.bold : FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
