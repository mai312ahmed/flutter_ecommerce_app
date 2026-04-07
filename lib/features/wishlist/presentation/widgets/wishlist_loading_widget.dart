import 'package:flutter/material.dart';
import 'package:flutter_ecommerce_app/core/utils/responsive_helper.dart';
import 'package:flutter_ecommerce_app/features/products/presentation/widgets/skeletons/product_skeleton.dart';

class WishlistLoadingWidget extends StatelessWidget {
  const WishlistLoadingWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: ResponsiveHelper.padding(all: 16),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: ResponsiveHelper.isDesktop(context)
            ? 4
            : ResponsiveHelper.isTablet(context)
                ? 3
                : 2,
        childAspectRatio: 0.65,
        crossAxisSpacing: ResponsiveHelper.width(16),
        mainAxisSpacing: ResponsiveHelper.height(16),
      ),
      itemCount: 6,
      itemBuilder: (context, index) => const ProductSkeletonItem(),
    );
  }
}
