import 'package:flutter/material.dart';
import '../../../../core/utils/responsive_helper.dart';

class TransactionIcon extends StatelessWidget {
  final Color color;
  final bool isDeposit;

  const TransactionIcon({
    super.key,
    required this.color,
    required this.isDeposit,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: ResponsiveHelper.width(48),
      height: ResponsiveHelper.width(48),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(ResponsiveHelper.radius(14)),
      ),
      child: Icon(
        isDeposit ? Icons.add_chart_rounded : Icons.shopping_bag_outlined,
        color: color,
        size: ResponsiveHelper.radius(24),
      ),
    );
  }
}
