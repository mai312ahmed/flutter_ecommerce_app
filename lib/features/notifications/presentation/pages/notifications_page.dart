import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/helpers/helper_method.dart';
import '../cubit/notifications_cubit.dart';
import '../widgets/notifications_clear_dialog.dart';
import '../widgets/notifications_view_body.dart';

class NotificationsPage extends StatelessWidget {
  const NotificationsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text('notifications.title'.tr()),
        centerTitle: true,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.clear_all),
            onPressed: () => _showDeleteConfirmation(context),
            tooltip: 'notifications.clear_all'.tr(),
          ),
        ],
      ),
      body: const NotificationsView(),
    );
  }

  void _showDeleteConfirmation(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => BlocProvider.value(
        value: context.read<NotificationsCubit>(),
        child: const NotificationsClearDialog(),
      ),
    );
  }
}

class NotificationsView extends StatelessWidget {
  const NotificationsView({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) {
          context.read<NotificationsCubit>().markAllAsRead();
        }
      },
      child: BlocListener<NotificationsCubit, NotificationsState>(
        listener: (context, state) {
          if (state.status == NotificationsStatus.failure) {
            HelperMethod.showSnackBar(
              context,
              state.errorMessage ?? 'errors.general_error',
              type: SnackBarType.error,
            );
          }
        },
        child: const NotificationsViewBody(),
      ),
    );
  }
}
