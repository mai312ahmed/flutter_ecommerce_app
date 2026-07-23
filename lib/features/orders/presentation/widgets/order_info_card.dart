import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors_extension.dart';
import '../../../../core/utils/responsive_helper.dart';

class OrderInfoCard extends StatelessWidget {
  final String shippingAddress;
  final String paymentMethod;

  const OrderInfoCard({
    super.key,
    required this.shippingAddress,
    required this.paymentMethod,
  });

  String _getPaymentMethodText(String method) {
    if (method == 'cash' || method == 'cash_on_delivery') {
      return 'payment.cash_on_delivery'.tr();
    }
    return 'payment.credit_card'.tr();
  }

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
        children: [
          _buildInfoRow(
            context,
            Icons.location_on_outlined,
            'shipping_address'.tr(),
            shippingAddress,
          ),
          Divider(height: ResponsiveHelper.height(24)),
          _buildInfoRow(
            context,
            Icons.payment,
            'payment_method'.tr(),
            _getPaymentMethodText(paymentMethod),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow(
    BuildContext context,
    IconData icon,
    String title,
    String value,
  ) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(
          icon,
          size: ResponsiveHelper.radius(20),
          color: Theme.of(context).hintColor,
        ),
        SizedBox(width: ResponsiveHelper.width(12)),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  color: Theme.of(context).hintColor,
                  fontSize: ResponsiveHelper.fontSize(12),
                ),
              ),
              SizedBox(height: ResponsiveHelper.height(4)),
              Text(
                value,
                style: TextStyle(
                  fontWeight: FontWeight.w500,
                  fontSize: ResponsiveHelper.fontSize(14),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
