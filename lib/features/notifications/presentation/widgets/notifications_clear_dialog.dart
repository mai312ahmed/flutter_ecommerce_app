import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:easy_localization/easy_localization.dart';
import '../cubit/notifications_cubit.dart';

class NotificationsClearDialog extends StatelessWidget {
  const NotificationsClearDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      title: Text('notifications.clear_all'.tr()),
      content: Text('notifications.clear_confirmation'.tr()),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text('common.cancel'.tr()),
        ),
        TextButton(
          onPressed: () {
            context.read<NotificationsCubit>().clearAll();
            Navigator.pop(context);
          },
          child: Text(
            'notifications.delete'.tr(),
            style: TextStyle(color: Theme.of(context).colorScheme.error),
          ),
        ),
      ],
    );
  }
}
