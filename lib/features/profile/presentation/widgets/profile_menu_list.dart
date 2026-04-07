import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/bloc/app_bloc.dart';
import '../../../../core/router/app_router.dart';
import 'package:flutter_ecommerce_app/features/auth/domain/entities/user.dart';
import '../models/profile_menu_item.dart';
import 'profile_menu_item_widget.dart';

class ProfileMenuList extends StatelessWidget {
  const ProfileMenuList({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AppBloc, AppState>(
      builder: (context, state) {
        return Column(
          children: profileMenuItems
              .where((item) {
                if (item.route == AppRouter.changePassword) {
                  return state.user?.provider == AuthProvider.email;
                }
                return true;
              })
              .map((item) => ProfileMenuItemWidget(item: item))
              .toList(),
        );
      },
    );
  }
}
