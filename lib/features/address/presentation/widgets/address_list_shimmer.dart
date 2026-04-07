import 'package:flutter/material.dart';
import 'package:flutter_ecommerce_app/core/utils/responsive_helper.dart';
import 'package:flutter_ecommerce_app/core/widgets/custom_shimmer.dart';

class AddressListShimmer extends StatelessWidget {
  const AddressListShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: EdgeInsets.symmetric(
        horizontal: ResponsiveHelper.width(12),
        vertical: ResponsiveHelper.height(10),
      ),
      itemCount: 5, // Show 5 shimmer items
      itemBuilder: (context, index) {
        return Container(
          margin: EdgeInsets.only(bottom: ResponsiveHelper.height(16)),
          padding: EdgeInsets.symmetric(
            horizontal: ResponsiveHelper.width(8),
            vertical: ResponsiveHelper.height(8),
          ),
          decoration: BoxDecoration(
            color: Theme.of(context).cardColor,
            borderRadius: BorderRadius.circular(ResponsiveHelper.radius(12)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CustomShimmer.circular(
                    height: ResponsiveHelper.radius(24),
                    width: ResponsiveHelper.radius(24),
                  ),
                  SizedBox(width: ResponsiveHelper.width(8)),
                  CustomShimmer.rectangular(
                    height: ResponsiveHelper.height(16),
                    width: ResponsiveHelper.width(100),
                  ),
                  const Spacer(),
                  CustomShimmer.rectangular(
                    height: ResponsiveHelper.height(16),
                    width: ResponsiveHelper.width(24),
                  ), // Menu icon placeholder
                ],
              ),
              SizedBox(height: ResponsiveHelper.height(12)),
              CustomShimmer.rectangular(
                height: ResponsiveHelper.height(14),
                width: ResponsiveHelper.width(150),
              ),
              SizedBox(height: ResponsiveHelper.height(4)),
              CustomShimmer.rectangular(
                height: ResponsiveHelper.height(14),
                width: ResponsiveHelper.width(100),
              ),
              SizedBox(height: ResponsiveHelper.height(8)),
              CustomShimmer.rectangular(
                height: ResponsiveHelper.height(14),
                width: double.infinity,
              ),
              SizedBox(height: ResponsiveHelper.height(4)),
              CustomShimmer.rectangular(
                height: ResponsiveHelper.height(14),
                width: ResponsiveHelper.width(200),
              ),
            ],
          ),
        );
      },
    );
  }
}
