import 'package:flutter/material.dart';
import 'package:flutter_ecommerce_app/core/widgets/custom_shimmer.dart';

class CouponSkeleton extends StatelessWidget {
  const CouponSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width:
          190, // Fixed width for skeleton looks cleaner usually, or we can make it random
      height: 65,
      decoration: BoxDecoration(
        color: Colors.grey[300],
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          Container(
            width: 50,
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: const Center(
              child: CustomShimmer.circular(height: 24, width: 24),
            ),
          ),

          const Expanded(
            child: Padding(
              padding: EdgeInsets.fromLTRB(12, 8, 8, 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CustomShimmer.rectangular(height: 12, width: 80),
                  SizedBox(height: 6),
                  CustomShimmer.rectangular(height: 10, width: 100),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
