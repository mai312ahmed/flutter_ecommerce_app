import 'package:flutter/material.dart';
import 'package:flutter_ecommerce_app/core/utils/responsive_helper.dart';

class DefaultAddressBadge extends StatelessWidget {
  const DefaultAddressBadge({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(
        horizontal: ResponsiveHelper.width(8),
      ),
      padding: EdgeInsets.symmetric(
        horizontal: ResponsiveHelper.width(8),
        vertical: ResponsiveHelper.height(4),
      ),
      decoration: BoxDecoration(
        color: Theme.of(context).primaryColor.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(
          ResponsiveHelper.radius(4),
        ),
      ),
      child: Text(
        'Default',
        style: TextStyle(
          color: Theme.of(context).primaryColor,
          fontSize: ResponsiveHelper.fontSize(10),
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
