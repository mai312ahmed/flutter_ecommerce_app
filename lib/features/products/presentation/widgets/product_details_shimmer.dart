import 'package:flutter/material.dart';
import 'package:flutter_ecommerce_app/core/utils/responsive_helper.dart';
import 'package:flutter_ecommerce_app/core/widgets/custom_shimmer.dart';
import 'package:flutter_ecommerce_app/core/widgets/custom_app_bar.dart';

class ProductDetailsShimmer extends StatelessWidget {
  const ProductDetailsShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final carouselHeight = (screenWidth * 0.85).clamp(250.0, 500.0);

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: const CustomAppBar(title: ''),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Image Carousel Shimmer
                    CustomShimmer.rectangular(
                      height: carouselHeight,
                      width: double.infinity,
                    ),

                    Container(
                      padding: ResponsiveHelper.padding(all: 20),
                      decoration: BoxDecoration(
                        color: Theme.of(context).cardColor,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Title Shimmer
                          CustomShimmer.rectangular(
                            height: 24,
                            width: screenWidth * 0.7,
                          ),
                          SizedBox(height: ResponsiveHelper.height(12)),

                          // Price Shimmer
                          CustomShimmer.rectangular(
                            height: 20,
                            width: screenWidth * 0.3,
                          ),
                          SizedBox(height: ResponsiveHelper.height(24)),

                          // Color Selector Label
                          CustomShimmer.rectangular(height: 16, width: 80),
                          SizedBox(height: ResponsiveHelper.height(12)),
                          // Colors Row
                          Row(
                            children: List.generate(
                              4,
                              (index) => Padding(
                                padding: const EdgeInsets.only(right: 12),
                                child: CustomShimmer.circular(
                                  height: 40,
                                  width: 40,
                                ),
                              ),
                            ),
                          ),
                          SizedBox(height: ResponsiveHelper.height(24)),

                          // Size Selector Label
                          CustomShimmer.rectangular(height: 16, width: 80),
                          SizedBox(height: ResponsiveHelper.height(12)),
                          // Sizes Row
                          Row(
                            children: List.generate(
                              4,
                              (index) => Padding(
                                padding: const EdgeInsets.only(right: 12),
                                child: CustomShimmer.rounded(
                                  height: 40,
                                  width: 60,
                                ),
                              ),
                            ),
                          ),
                          SizedBox(height: ResponsiveHelper.height(32)),

                          // Description Label
                          CustomShimmer.rectangular(height: 18, width: 100),
                          SizedBox(height: ResponsiveHelper.height(12)),
                          // Description Lines
                          CustomShimmer.rectangular(
                            height: 14,
                            width: double.infinity,
                          ),
                          SizedBox(height: ResponsiveHelper.height(8)),
                          CustomShimmer.rectangular(
                            height: 14,
                            width: double.infinity,
                          ),
                          SizedBox(height: ResponsiveHelper.height(8)),
                          CustomShimmer.rectangular(
                            height: 14,
                            width: screenWidth * 0.6,
                          ),

                          SizedBox(height: ResponsiveHelper.height(40)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            // Bottom Action Bar Shimmer
            Container(
              padding: ResponsiveHelper.padding(horizontal: 20, vertical: 12),
              decoration: BoxDecoration(
                color: Theme.of(context).cardColor,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: .05),
                    blurRadius: 10,
                    offset: const Offset(0, -5),
                  ),
                ],
              ),
              child: SafeArea(
                top: false,
                child: Row(
                  children: [
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const CustomShimmer.rectangular(height: 12, width: 50),
                        SizedBox(height: ResponsiveHelper.height(4)),
                        const CustomShimmer.rectangular(height: 20, width: 80),
                      ],
                    ),
                    const Spacer(),
                    CustomShimmer.rounded(height: 50, width: screenWidth * 0.5),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
