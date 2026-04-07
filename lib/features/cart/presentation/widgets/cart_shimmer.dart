import 'package:flutter/material.dart';
import 'package:flutter_ecommerce_app/core/utils/responsive_helper.dart';
import 'package:flutter_ecommerce_app/core/widgets/custom_shimmer.dart';

class CartShimmer extends StatelessWidget {
  const CartShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Cart Items List Shimmer
        Expanded(
          child: ListView.builder(
            padding: EdgeInsets.symmetric(
              horizontal: ResponsiveHelper.width(20),
              vertical: ResponsiveHelper.height(16),
            ),
            itemCount: 3,
            physics: const NeverScrollableScrollPhysics(),
            itemBuilder: (context, index) {
              return Container(
                margin: EdgeInsets.only(bottom: ResponsiveHelper.height(16)),
                padding: EdgeInsets.all(ResponsiveHelper.width(12)),
                decoration: BoxDecoration(
                  color: Theme.of(context).cardColor,
                  borderRadius: BorderRadius.circular(
                    ResponsiveHelper.radius(16),
                  ),
                ),
                child: Row(
                  children: [
                    // Checkbox Placeholder
                    CustomShimmer.circular(height: 22, width: 22),
                    SizedBox(width: ResponsiveHelper.width(12)),

                    // Image Placeholder
                    CustomShimmer.rounded(height: 85, width: 85),
                    SizedBox(width: ResponsiveHelper.width(12)),

                    // Content Placeholder
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              CustomShimmer.rounded(height: 16, width: 120),
                              CustomShimmer.circular(height: 20, width: 20),
                            ],
                          ),
                          SizedBox(height: ResponsiveHelper.height(8)),
                          CustomShimmer.rounded(height: 12, width: 80),
                          SizedBox(height: ResponsiveHelper.height(16)),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              CustomShimmer.rounded(height: 16, width: 60),
                              CustomShimmer.rounded(height: 24, width: 80),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),

        // Summary Shimmer
        Container(
          padding: EdgeInsets.all(ResponsiveHelper.width(20)),
          decoration: BoxDecoration(
            color: Theme.of(context).cardColor,
            borderRadius: BorderRadius.vertical(
              top: Radius.circular(ResponsiveHelper.radius(24)),
            ),
          ),
          child: Column(
            children: [
              _buildSummaryRow(),
              SizedBox(height: ResponsiveHelper.height(12)),
              _buildSummaryRow(),
              SizedBox(height: ResponsiveHelper.height(16)),
              const Divider(),
              SizedBox(height: ResponsiveHelper.height(16)),
              _buildSummaryRow(isTotal: true),
              SizedBox(height: ResponsiveHelper.height(24)),
              CustomShimmer.rounded(height: 55, width: double.infinity),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSummaryRow({bool isTotal = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        CustomShimmer.rounded(
          height: isTotal ? 20 : 14,
          width: isTotal ? 100 : 80,
        ),
        CustomShimmer.rounded(
          height: isTotal ? 20 : 14,
          width: isTotal ? 80 : 60,
        ),
      ],
    );
  }
}
