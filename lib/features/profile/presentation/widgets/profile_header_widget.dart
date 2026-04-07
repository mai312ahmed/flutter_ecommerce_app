import 'package:flutter/material.dart';
import '../../../../core/utils/responsive_helper.dart';
import 'profile_avatar_widget.dart';
import 'profile_info_widget.dart';

class ProfileHeaderWidget extends StatelessWidget {
  const ProfileHeaderWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const ProfileAvatarWidget(),
        SizedBox(height: ResponsiveHelper.height(16)),
        const ProfileInfoWidget(),
      ],
    );
  }
}
