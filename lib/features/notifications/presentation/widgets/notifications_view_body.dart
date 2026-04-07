import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:easy_localization/easy_localization.dart';
import '../../../../core/widgets/error_widget.dart' as custom;
import '../cubit/notifications_cubit.dart';
import 'notifications_empty_state.dart';
import 'notifications_shimmer.dart';
import 'notifications_list.dart';

class NotificationsViewBody extends StatelessWidget {
  const NotificationsViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NotificationsCubit, NotificationsState>(
      builder: (context, state) {
        if (state.status == NotificationsStatus.loading) {
          return const NotificationsShimmer();
        }
        if (state.status == NotificationsStatus.failure) {
          return custom.ErrorWidget(
            message: (state.errorMessage ?? 'errors.general_error').tr(),
            onRetry: () =>
                context.read<NotificationsCubit>().loadNotifications(),
          );
        }
        if (state.status == NotificationsStatus.loaded) {
          if (state.notifications.isEmpty) {
            return const NotificationsEmptyState();
          }
          return NotificationsList(notifications: state.notifications);
        }
        return const SizedBox.shrink();
      },
    );
  }
}
