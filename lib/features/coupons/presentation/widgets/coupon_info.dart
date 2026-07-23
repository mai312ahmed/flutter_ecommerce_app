import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import '../../../../core/utils/responsive_helper.dart';

class CouponInfo extends StatelessWidget {
  final String code;
  final String description;
  final DateTime? expiryDate;

  const CouponInfo({
    super.key,
    required this.code,
    required this.description,
    this.expiryDate,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            code,
            style: TextStyle(
              fontSize: ResponsiveHelper.fontSize(18),
              fontWeight: FontWeight.bold,
              letterSpacing: 1.2,
            ),
          ),
          SizedBox(height: ResponsiveHelper.height(4)),
          Text(
            description,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: ResponsiveHelper.fontSize(14),
              color: Theme.of(context).hintColor,
            ),
          ),
          if (expiryDate != null) ...[
            SizedBox(height: ResponsiveHelper.height(8)),
            Text(
              '${'coupons.expires'.tr()}: ${DateFormat.yMMMd().format(expiryDate!)}',
              style: TextStyle(
                fontSize: ResponsiveHelper.fontSize(12),
                color: Theme.of(context).colorScheme.error.withValues(alpha: 0.7),
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
