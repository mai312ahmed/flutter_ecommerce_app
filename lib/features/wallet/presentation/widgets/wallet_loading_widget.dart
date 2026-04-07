import 'package:flutter/material.dart';
import '../../../../core/utils/responsive_helper.dart';
import '../../../../core/widgets/custom_shimmer.dart';

class WalletLoadingWidget extends StatelessWidget {
  const WalletLoadingWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: ResponsiveHelper.padding(all: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          CustomShimmer.rounded(
            height: ResponsiveHelper.height(140),
            radius: 20,
          ),
          SizedBox(height: ResponsiveHelper.height(32)),
          Align(
            alignment: Alignment.centerLeft,
            child: CustomShimmer.rectangular(
              width: ResponsiveHelper.width(150),
              height: ResponsiveHelper.height(20),
            ),
          ),
          SizedBox(height: ResponsiveHelper.height(16)),

          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: 5,
            separatorBuilder: (_, __) =>
                SizedBox(height: ResponsiveHelper.height(12)),
            itemBuilder: (_, __) => CustomShimmer.rounded(
              height: ResponsiveHelper.height(80),
              radius: 16,
            ),
          ),
        ],
      ),
    );
  }
}
