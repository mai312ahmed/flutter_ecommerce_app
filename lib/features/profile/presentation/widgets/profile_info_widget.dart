import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:easy_localization/easy_localization.dart';
import '../../../../core/bloc/app_bloc.dart';
import '../../../../core/utils/responsive_helper.dart';

class ProfileInfoWidget extends StatelessWidget {
  const ProfileInfoWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AppBloc, AppState>(
      builder: (context, state) {
        final user = state.user;
        return Column(
          children: [
            Text(
              user?.name ?? 'profile.guest'.tr(),
              style: TextStyle(
                fontSize: ResponsiveHelper.fontSize(24),
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: ResponsiveHelper.height(4)),
            Text(
              user?.email ?? '',
              style: TextStyle(
                fontSize: ResponsiveHelper.fontSize(14),
                color: Theme.of(context).hintColor,
              ),
            ),
          ],
        );
      },
    );
  }
}
