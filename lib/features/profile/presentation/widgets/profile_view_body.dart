import 'package:flutter/material.dart';
import '../../../../core/utils/responsive_helper.dart';
import 'profile_header_widget.dart';
import 'profile_actions_widget.dart';
import 'profile_menu_list.dart';

class ProfileViewBody extends StatelessWidget {
  const ProfileViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          SizedBox(height: ResponsiveHelper.height(20)),
          const ProfileHeaderWidget(),
          SizedBox(height: ResponsiveHelper.height(24)),
          const ProfileActionsWidget(),
          SizedBox(height: ResponsiveHelper.height(32)),
          const ProfileMenuList(),
          SizedBox(height: ResponsiveHelper.height(140)),
        ],
      ),
    );
  }
}
