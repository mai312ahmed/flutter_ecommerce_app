import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:animate_do/animate_do.dart';
import '../../../../core/utils/responsive_helper.dart';
import '../../data/models/notification_model.dart';
import '../cubit/notifications_cubit.dart';
import 'notification_item.dart';

class NotificationsList extends StatelessWidget {
  final List<NotificationModel> notifications;

  const NotificationsList({super.key, required this.notifications});

  @override
  Widget build(BuildContext context) {
    final groups = _groupNotifications(notifications);

    return RefreshIndicator(
      onRefresh: () => context.read<NotificationsCubit>().loadNotifications(),
      child: ListView.builder(
        padding: ResponsiveHelper.padding(all: 16),
        itemCount: groups.length,
        itemBuilder: (context, index) {
          final group = groups[index];
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(context, group['title'] as String),
              ...(group['items'] as List<NotificationModel>).map(
                (item) => NotificationItem(item: item),
              ),
              SizedBox(height: ResponsiveHelper.height(16)),
            ],
          );
        },
      ),
    );
  }

  Widget _buildHeader(BuildContext context, String title) {
    return FadeInLeft(
      duration: const Duration(milliseconds: 500),
      child: Padding(
        padding: ResponsiveHelper.padding(vertical: 12, horizontal: 4),
        child: Text(
          title,
          style: TextStyle(
            fontSize: ResponsiveHelper.fontSize(14),
            fontWeight: FontWeight.w800,
            color: Theme.of(context).hintColor,
            letterSpacing: 1.2,
          ),
        ),
      ),
    );
  }

  List<Map<String, dynamic>> _groupNotifications(List<NotificationModel> list) {
    final now = DateTime.now();
    final today = list.where((n) => _isSameDay(n.timestamp, now)).toList();
    final yesterday = list
        .where(
          (n) => _isSameDay(n.timestamp, now.subtract(const Duration(days: 1))),
        )
        .toList();
    final older = list
        .where(
          (n) => n.timestamp.isBefore(
            DateTime(
              now.year,
              now.month,
              now.day,
            ).subtract(const Duration(days: 1)),
          ),
        )
        .toList();

    return [
      if (today.isNotEmpty)
        {'title': 'notifications.today'.tr(), 'items': today},
      if (yesterday.isNotEmpty)
        {'title': 'notifications.yesterday'.tr(), 'items': yesterday},
      if (older.isNotEmpty)
        {'title': 'notifications.older'.tr(), 'items': older},
    ];
  }

  bool _isSameDay(DateTime d1, DateTime d2) =>
      d1.day == d2.day && d1.month == d2.month && d1.year == d2.year;
}
