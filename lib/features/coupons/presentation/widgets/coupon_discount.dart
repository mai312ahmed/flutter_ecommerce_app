import 'package:flutter/material.dart';
import '../../../../core/utils/responsive_helper.dart';

class CouponDiscount extends StatelessWidget {
  final String discount;
  final Color primaryColor;

  const CouponDiscount({
    super.key,
    required this.discount,
    required this.primaryColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: ResponsiveHelper.radius(70),
      height: ResponsiveHelper.radius(70),
      decoration: BoxDecoration(
        color: primaryColor.withValues(alpha: 0.1),
        shape: BoxShape.circle,
      ),
      child: Center(
        child: Text(
          discount,
          style: TextStyle(
            fontSize: ResponsiveHelper.fontSize(20),
            fontWeight: FontWeight.bold,
            color: primaryColor,
          ),
        ),
      ),
    );
  }
}
