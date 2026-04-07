import 'package:flutter/material.dart';
import '../../../../core/utils/responsive_helper.dart';
import '../../../../core/widgets/custom_shimmer.dart';

class NotificationsShimmer extends StatelessWidget {
  const NotificationsShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: ResponsiveHelper.padding(all: 16),
      itemCount: 8,
      itemBuilder: (context, index) {
        return Container(
          margin: EdgeInsets.only(bottom: ResponsiveHelper.height(12)),
          padding: ResponsiveHelper.padding(all: 16),
          decoration: BoxDecoration(
            color: Theme.of(context).cardColor,
            borderRadius: BorderRadius.circular(ResponsiveHelper.radius(20)),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomShimmer.rounded(
                height: 48,
                width: 48,
                radius: 14,
              ),
              SizedBox(width: ResponsiveHelper.width(16)),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomShimmer.rectangular(
                      height: 15,
                      width: 150,
                    ),
                    SizedBox(height: ResponsiveHelper.height(8)),
                    CustomShimmer.rectangular(
                      height: 13,
                      width: double.infinity,
                    ),
                    SizedBox(height: ResponsiveHelper.height(4)),
                    CustomShimmer.rectangular(
                      height: 13,
                      width: 200,
                    ),
                    SizedBox(height: ResponsiveHelper.height(10)),
                    CustomShimmer.rectangular(
                      height: 11,
                      width: 60,
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
