import 'package:flutter/material.dart';
import 'package:flutter_ecommerce_app/core/widgets/custom_shimmer.dart';

class CategorySkeletonItem extends StatelessWidget {
  const CategorySkeletonItem({super.key});

  @override
  Widget build(BuildContext context) {
    return const FittedBox(
      fit: BoxFit.scaleDown,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CustomShimmer.circular(height: 50, width: 50),
          SizedBox(height: 8),
          CustomShimmer.rectangular(height: 10, width: 40),
        ],
      ),
    );
  }
}

class CategoryListSkeleton extends StatelessWidget {
  const CategoryListSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return SliverPadding(
      padding: const EdgeInsets.all(16),
      sliver: SliverGrid(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 5,
          mainAxisSpacing: 16,
          crossAxisSpacing: 8,
          childAspectRatio: 0.65,
        ),
        delegate: SliverChildBuilderDelegate(
          (context, index) => const CategorySkeletonItem(),
          childCount: 5,
        ),
      ),
    );
  }
}
