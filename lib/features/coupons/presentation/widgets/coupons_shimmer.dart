import 'package:flutter/material.dart';
import '../../../../core/utils/responsive_helper.dart';
import '../../../../core/widgets/custom_shimmer.dart';

class CouponsShimmer extends StatelessWidget {
  const CouponsShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: 5,
      padding: ResponsiveHelper.padding(all: 16),
      itemBuilder: (context, index) {
        return Container(
          margin: ResponsiveHelper.padding(vertical: 8.0),
          padding: ResponsiveHelper.padding(all: 20.0),
          decoration: BoxDecoration(
            color: Theme.of(context).cardColor,
            borderRadius: BorderRadius.circular(ResponsiveHelper.radius(16)),
          ),
          child: Row(
            children: [
              CustomShimmer.circular(
                height: ResponsiveHelper.radius(70),
                width: ResponsiveHelper.radius(70),
              ),
              SizedBox(width: ResponsiveHelper.width(20)),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CustomShimmer.rounded(
                      height: ResponsiveHelper.height(18),
                      width: 100,
                    ),
                    SizedBox(height: ResponsiveHelper.height(8)),
                    CustomShimmer.rounded(
                      height: ResponsiveHelper.height(14),
                      width: double.infinity,
                    ),
                    SizedBox(height: ResponsiveHelper.height(4)),
                    CustomShimmer.rounded(
                      height: ResponsiveHelper.height(14),
                      width: 150,
                    ),
                  ],
                ),
              ),
              SizedBox(width: ResponsiveHelper.width(10)),
              CustomShimmer.circular(
                height: ResponsiveHelper.radius(24),
                width: ResponsiveHelper.radius(24),
              ),
            ],
          ),
        );
      },
    );
  }
}
