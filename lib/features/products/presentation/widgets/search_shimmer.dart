import 'package:flutter/material.dart';
import 'package:flutter_ecommerce_app/core/utils/responsive_helper.dart';
import 'skeletons/product_skeleton.dart';

class SearchShimmer extends StatelessWidget {
  const SearchShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: ResponsiveHelper.padding(all: 16),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: ResponsiveHelper.isTablet(context) ? 4 : 2,
        childAspectRatio: 0.7,
        crossAxisSpacing: ResponsiveHelper.width(16),
        mainAxisSpacing: ResponsiveHelper.height(16),
      ),
      itemCount: 6,
      itemBuilder: (context, index) => const ProductSkeletonItem(),
    );
  }
}
