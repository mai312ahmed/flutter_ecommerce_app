import 'package:flutter/material.dart';
import 'package:flutter_ecommerce_app/core/utils/responsive_helper.dart';
import 'package:flutter_ecommerce_app/core/widgets/custom_shimmer.dart';

class OrdersShimmer extends StatelessWidget {
  const OrdersShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: 6,
      padding: ResponsiveHelper.padding(all: 16),
      itemBuilder: (context, index) {
        return Container(
          margin: EdgeInsets.only(bottom: ResponsiveHelper.height(16)),
          padding: ResponsiveHelper.padding(all: 16),
          decoration: BoxDecoration(
            color: Theme.of(context).cardColor,
            borderRadius: BorderRadius.circular(ResponsiveHelper.radius(16)),
          ),
          child: Row(
            children: [
              // Icon Circle
              CustomShimmer.circular(height: 44, width: 44),
              SizedBox(width: ResponsiveHelper.width(16)),

              // Info
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomShimmer.rounded(height: 16, width: 100),
                    SizedBox(height: ResponsiveHelper.height(8)),
                    CustomShimmer.rounded(height: 12, width: 60),
                  ],
                ),
              ),

              // Price and Status
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  CustomShimmer.rounded(height: 16, width: 50),
                  SizedBox(height: ResponsiveHelper.height(8)),
                  CustomShimmer.rounded(height: 20, width: 40),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}
