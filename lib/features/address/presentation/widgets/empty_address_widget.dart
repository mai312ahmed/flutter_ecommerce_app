import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import '../../../../core/utils/responsive_helper.dart';

class EmptyAddressWidget extends StatelessWidget {
  const EmptyAddressWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.location_off_outlined,
            size: ResponsiveHelper.height(64),
            color: Theme.of(context).disabledColor,
          ),
          SizedBox(height: ResponsiveHelper.height(16)),
          Text(
            'address.empty'.tr(),
            style: TextStyle(
              fontSize: ResponsiveHelper.fontSize(16),
              color: Theme.of(context).disabledColor,
            ),
          ),
        ],
      ),
    );
  }
}
