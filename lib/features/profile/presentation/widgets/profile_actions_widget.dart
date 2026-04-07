import 'package:flutter/material.dart';
import 'profile_edit_button.dart';

class ProfileActionsWidget extends StatelessWidget {
  const ProfileActionsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return const Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        ProfileEditButton(),
      ],
    );
  }
}
