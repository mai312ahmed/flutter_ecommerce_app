import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_ecommerce_app/core/utils/responsive_helper.dart';

class ProductEmptyState extends StatelessWidget {
  const ProductEmptyState({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.search_off,
            size: ResponsiveHelper.radius(64),
            color: Colors.grey[400],
          ),
          SizedBox(height: ResponsiveHelper.height(16)),
          Text(
            'search.no_results'.tr(),
            style: TextStyle(
              color: Colors.grey[600],
              fontSize: ResponsiveHelper.fontSize(16),
            ),
          ),
        ],
      ),
    );
  }
}
