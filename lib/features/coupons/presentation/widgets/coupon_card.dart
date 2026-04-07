import 'package:flutter/material.dart';
import '../../../../core/utils/responsive_helper.dart';
import '../../domain/entities/coupon.dart';
import 'coupon_discount.dart';
import 'coupon_info.dart';
import 'coupon_ticket_clipper.dart';

class CouponCard extends StatelessWidget {
  final Coupon coupon;

  const CouponCard({super.key, required this.coupon});

  @override
  Widget build(BuildContext context) {
    final primaryColor = Theme.of(context).primaryColor;

    return Container(
      margin: ResponsiveHelper.padding(vertical: 8.0),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(ResponsiveHelper.radius(16)),
        boxShadow: [
          BoxShadow(
            color: Theme.of(context).shadowColor.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(ResponsiveHelper.radius(16)),
        child: CouponTicketClipper(
          child: Padding(
            padding: ResponsiveHelper.padding(all: 20.0),
            child: Row(
              children: [
                CouponDiscount(
                  discount: coupon.discount,
                  primaryColor: primaryColor,
                ),
                SizedBox(width: ResponsiveHelper.width(20)),
                CouponInfo(
                  code: coupon.code,
                  description: coupon.description,
                  expiryDate: coupon.expiryDate,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
