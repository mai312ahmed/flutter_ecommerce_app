import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_ecommerce_app/core/utils/responsive_helper.dart';

class EmptyWishlistWidget extends StatelessWidget {
  const EmptyWishlistWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.favorite_border,
            size: ResponsiveHelper.radius(64),
            color: Theme.of(context).disabledColor,
          ),
          SizedBox(height: ResponsiveHelper.height(16)),
          Text(
            'wishlist.empty'.tr(),
            style: TextStyle(
              fontSize: ResponsiveHelper.fontSize(16),
              color: Theme.of(context).disabledColor,
            ),
          ),
        ],
      ),
    );
  }
}
