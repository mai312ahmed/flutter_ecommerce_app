import 'package:flutter/material.dart';
import 'package:flutter_ecommerce_app/core/utils/responsive_helper.dart';
import 'package:flutter_ecommerce_app/core/widgets/custom_shimmer.dart';

class CheckoutShimmer extends StatelessWidget {
  const CheckoutShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: ResponsiveHelper.padding(all: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Address Selection Shimmer
          _buildSectionCard(
            context,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CustomShimmer.rounded(height: 18, width: 100),
                    CustomShimmer.rounded(height: 14, width: 60),
                  ],
                ),
                SizedBox(height: ResponsiveHelper.height(16)),
                Row(
                  children: [
                    CustomShimmer.circular(height: 24, width: 24),
                    SizedBox(width: ResponsiveHelper.width(12)),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CustomShimmer.rounded(height: 14, width: 120),
                          SizedBox(height: ResponsiveHelper.height(6)),
                          CustomShimmer.rounded(
                            height: 12,
                            width: double.infinity,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          SizedBox(height: ResponsiveHelper.height(16)),

          // Payment Method Shimmer
          _buildSectionCard(
            context,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomShimmer.rounded(height: 18, width: 120),
                SizedBox(height: ResponsiveHelper.height(16)),
                _buildPaymentOption(),
                SizedBox(height: ResponsiveHelper.height(12)),
                _buildPaymentOption(),
              ],
            ),
          ),

          SizedBox(height: ResponsiveHelper.height(16)),

          // Order Summary Shimmer
          _buildSectionCard(
            context,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomShimmer.rounded(height: 18, width: 110),
                SizedBox(height: ResponsiveHelper.height(16)),
                _buildSummaryRow(),
                SizedBox(height: ResponsiveHelper.height(8)),
                _buildSummaryRow(),
                SizedBox(height: ResponsiveHelper.height(8)),
                _buildSummaryRow(),
                const Divider(height: 24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CustomShimmer.rounded(height: 18, width: 100),
                    CustomShimmer.rounded(height: 22, width: 80),
                  ],
                ),
              ],
            ),
          ),

          SizedBox(height: ResponsiveHelper.height(24)),

          // Place Order Button Shimmer
          CustomShimmer.rounded(height: 55, width: double.infinity),
        ],
      ),
    );
  }

  Widget _buildSectionCard(BuildContext context, {required Widget child}) {
    return Container(
      padding: ResponsiveHelper.padding(all: 16),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(ResponsiveHelper.radius(12)),
        boxShadow: [
          BoxShadow(
            color: Theme.of(context).shadowColor.withValues(alpha: 0.05),
            blurRadius: ResponsiveHelper.width(10),
            offset: Offset(0, ResponsiveHelper.height(4)),
          ),
        ],
      ),
      child: child,
    );
  }

  Widget _buildPaymentOption() {
    return Row(
      children: [
        CustomShimmer.circular(height: 20, width: 20),
        SizedBox(width: ResponsiveHelper.width(12)),
        CustomShimmer.rounded(height: 14, width: 80),
      ],
    );
  }

  Widget _buildSummaryRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        CustomShimmer.rounded(height: 12, width: 70),
        CustomShimmer.rounded(height: 12, width: 50),
      ],
    );
  }
}
