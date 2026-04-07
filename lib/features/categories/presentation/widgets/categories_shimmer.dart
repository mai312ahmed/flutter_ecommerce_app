import 'package:flutter/material.dart';
import 'package:flutter_ecommerce_app/core/utils/responsive_helper.dart';
import 'package:flutter_ecommerce_app/core/widgets/custom_shimmer.dart';

class CategoriesShimmer extends StatelessWidget {
  const CategoriesShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: ResponsiveHelper.width(100, min: 85, max: 130),
          decoration: BoxDecoration(
            color: Theme.of(context).scaffoldBackgroundColor,
            border: Border(
              right: BorderSide(
                color: Theme.of(context).dividerColor,
                width: 1,
              ),
            ),
          ),
          child: ListView.builder(
            itemCount: 10,
            physics: const NeverScrollableScrollPhysics(),
            itemBuilder: (context, index) {
              return Padding(
                padding: ResponsiveHelper.padding(
                  vertical: 10.0,
                  horizontal: 4.0,
                ),
                child: Column(
                  children: [
                    CustomShimmer.circular(
                      height: ResponsiveHelper.radius(26),
                      width: ResponsiveHelper.radius(26),
                    ),
                    SizedBox(height: ResponsiveHelper.height(6)),
                    CustomShimmer.rounded(
                      height: ResponsiveHelper.fontSize(11),
                      width: 45,
                    ),
                  ],
                ),
              );
            },
          ),
        ),

        // Content Shimmer
        Expanded(
          child: Container(
            color: Theme.of(context).scaffoldBackgroundColor,
            padding: const EdgeInsets.all(16),
            child: GridView.builder(
              itemCount: 9,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              padding: ResponsiveHelper.padding(all: 12),
              gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                maxCrossAxisExtent: 180,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 0.85,
              ),
              itemBuilder: (context, index) {
                return Container(
                  padding: ResponsiveHelper.padding(
                    vertical: 10,
                    horizontal: 8,
                  ),
                  decoration: BoxDecoration(
                    color: Theme.of(context).cardColor,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: Theme.of(
                        context,
                      ).dividerColor.withValues(alpha: 0.1),
                    ),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        padding: ResponsiveHelper.padding(all: 12),
                        decoration: BoxDecoration(
                          color: Theme.of(context).scaffoldBackgroundColor,
                          shape: BoxShape.circle,
                        ),
                        child: CustomShimmer.circular(
                          height: ResponsiveHelper.radius(24),
                          width: ResponsiveHelper.radius(24),
                        ),
                      ),
                      SizedBox(height: ResponsiveHelper.height(8)),
                      CustomShimmer.rounded(
                        height: ResponsiveHelper.fontSize(13),
                        width: 65,
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}
