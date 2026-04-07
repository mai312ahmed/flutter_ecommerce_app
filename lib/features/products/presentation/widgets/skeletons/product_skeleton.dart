import 'package:flutter/material.dart';
import 'package:flutter_ecommerce_app/core/utils/responsive_helper.dart';
import 'package:flutter_ecommerce_app/core/widgets/custom_shimmer.dart';

class ProductSkeletonItem extends StatelessWidget {
  const ProductSkeletonItem({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.vertical(
                top: Radius.circular(ResponsiveHelper.radius(16)),
              ),
              child:  CustomShimmer.rounded(
                width: double.infinity,
                height: double.infinity,
              ),
            ),
          ),
          SizedBox(height: ResponsiveHelper.height(8)),
          Padding(
            padding: ResponsiveHelper.padding(horizontal: 8.0),
            child: CustomShimmer.rectangular(
              height: ResponsiveHelper.height(14),
              width: ResponsiveHelper.width(100),
            ),
          ),
          SizedBox(height: ResponsiveHelper.height(4)),
          Padding(
            padding: ResponsiveHelper.padding(horizontal: 8.0),
            child: CustomShimmer.rectangular(
              height: ResponsiveHelper.height(14),
              width: ResponsiveHelper.width(60),
            ),
          ),
          SizedBox(height: ResponsiveHelper.height(8)),
        ],
      ),
    );
  }
}

class ProductGridSkeleton extends StatelessWidget {
  const ProductGridSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return SliverPadding(
      padding: ResponsiveHelper.padding(all: 16),
      sliver: SliverGrid(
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
        delegate: SliverChildBuilderDelegate(
          (context, index) => const ProductSkeletonItem(),
          childCount: 6, // Show 6 skeleton items
        ),
      ),
    );
  }
}
