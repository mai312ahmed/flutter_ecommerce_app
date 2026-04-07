import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import '../../../../core/utils/responsive_helper.dart';

class TransactionAmount extends StatelessWidget {
  final double amount;
  final String prefix;
  final Color color;

  const TransactionAmount({
    super.key,
    required this.amount,
    required this.prefix,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Text(
          '$prefix${'common.currency'.tr()}${amount.toStringAsFixed(2)}',
          style: TextStyle(
            color: color,
            fontWeight: FontWeight.bold,
            fontSize: ResponsiveHelper.fontSize(16),
          ),
        ),
        SizedBox(height: ResponsiveHelper.height(4)),
        Icon(
          Icons.chevron_right_rounded,
          size: ResponsiveHelper.radius(16),
          color: Theme.of(context).hintColor.withValues(alpha: 0.3),
        ),
      ],
    );
  }
}
