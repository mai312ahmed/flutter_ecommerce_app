import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_ecommerce_app/core/utils/responsive_helper.dart';

class PaymentMethodSelectionWidget extends StatelessWidget {
  final String selectedPaymentMethod;
  final ValueChanged<String?> onMethodChanged;
  final double? walletBalance;

  const PaymentMethodSelectionWidget({
    super.key,
    required this.selectedPaymentMethod,
    required this.onMethodChanged,
    this.walletBalance,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'payment.method'.tr(),
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            fontSize: ResponsiveHelper.fontSize(18),
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: ResponsiveHelper.height(16)),

        if (walletBalance != null) ...[
          _buildPaymentOption(
            context,
            value: 'wallet',
            title: 'payment.wallet'.tr(
              args: [walletBalance!.toStringAsFixed(2)],
            ),
            subtitle: 'payment.secure_payment'.tr(),
            icon: Icons.account_balance_wallet,
          ),
          SizedBox(height: ResponsiveHelper.height(12)),
        ],

        _buildPaymentOption(
          context,
          value: 'credit_card',
          title: 'payment.credit_card'.tr(),
          subtitle: 'payment.secure_payment'.tr(),
          icon: Icons.credit_card,
        ),
        SizedBox(height: ResponsiveHelper.height(12)),
        _buildPaymentOption(
          context,
          value: 'cash',
          title: 'payment.cash_on_delivery'.tr(),
          subtitle: 'payment.pay_on_delivery_desc'.tr(),
          icon: Icons.money,
        ),
      ],
    );
  }

  Widget _buildPaymentOption(
    BuildContext context, {
    required String value,
    required String title,
    required String subtitle,
    required IconData icon,
  }) {
    final isSelected = selectedPaymentMethod == value;
    final theme = Theme.of(context);

    return InkWell(
      onTap: () => onMethodChanged(value),
      borderRadius: BorderRadius.circular(ResponsiveHelper.radius(12)),
      child: Container(
        padding: ResponsiveHelper.padding(all: 12),
        decoration: BoxDecoration(
          border: Border.all(
            color: isSelected ? theme.primaryColor : theme.dividerColor,
            width: isSelected ? 2 : 1,
          ),
          borderRadius: BorderRadius.circular(ResponsiveHelper.radius(12)),
          color: isSelected ? theme.primaryColor.withValues(alpha: 0.05) : null,
        ),
        child: Row(
          children: [
            Container(
              width: ResponsiveHelper.width(20),
              height: ResponsiveHelper.width(20),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: isSelected ? theme.primaryColor : theme.hintColor,
                  width: 2,
                ),
              ),
              child: isSelected
                  ? Center(
                      child: Container(
                        width: ResponsiveHelper.width(10),
                        height: ResponsiveHelper.width(10),
                        decoration: BoxDecoration(
                          color: theme.primaryColor,
                          shape: BoxShape.circle,
                        ),
                      ),
                    )
                  : null,
            ),
            SizedBox(width: ResponsiveHelper.width(12)),

            Icon(
              icon,
              color: isSelected ? theme.primaryColor : theme.hintColor,
              size: ResponsiveHelper.width(28),
            ),
            SizedBox(width: ResponsiveHelper.width(12)),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: ResponsiveHelper.fontSize(16),
                      color: isSelected ? theme.primaryColor : theme.textTheme.bodyLarge?.color,
                    ),
                  ),
                  SizedBox(height: ResponsiveHelper.height(4)),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: ResponsiveHelper.fontSize(12),
                      color: theme.hintColor,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
