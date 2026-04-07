import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/bloc/app_bloc.dart';
import '../../../../core/di/injection.dart';
import '../cubit/profile_cubit.dart';
import 'avatar_image_circle.dart';

class ProfileAvatarWidget extends StatelessWidget {
  const ProfileAvatarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<ProfileCubit>(),
      child: BlocBuilder<AppBloc, AppState>(
        builder: (context, appState) {
          return AvatarImageCircle(
            imagePath: appState.user?.avatar,
            showEditButton: false,
          );
        },
      ),
    );
  }
}
