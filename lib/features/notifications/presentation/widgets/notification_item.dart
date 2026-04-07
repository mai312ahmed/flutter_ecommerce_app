import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:animate_do/animate_do.dart';
import '../../../../core/utils/responsive_helper.dart';
import '../../data/models/notification_model.dart';
import '../cubit/notifications_cubit.dart';

class NotificationItem extends StatelessWidget {
  final NotificationModel item;

  const NotificationItem({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: Key(item.id),
      direction: DismissDirection.endToStart,
      onDismissed: (_) {
        context.read<NotificationsCubit>().deleteNotification(item.id);
      },
      background: Container(
        margin: EdgeInsets.only(bottom: ResponsiveHelper.height(12)),
        decoration: BoxDecoration(
          color: Colors.redAccent,
          borderRadius: BorderRadius.circular(ResponsiveHelper.radius(20)),
        ),
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20),
        child: const Icon(Icons.delete_outline, color: Colors.white),
      ),
      child: FadeInUp(
        child: Container(
          margin: EdgeInsets.only(bottom: ResponsiveHelper.height(12)),
          decoration: BoxDecoration(
            color: Theme.of(context).cardColor,
            borderRadius: BorderRadius.circular(ResponsiveHelper.radius(20)),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.03),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
            border: !item.isRead
                ? Border.all(
                    color: Theme.of(
                      context,
                    ).primaryColor.withValues(alpha: 0.2),
                    width: 1.5,
                  )
                : Border.all(color: Colors.transparent, width: 1.5),
          ),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: () {
                if (!item.isRead) {
                  context.read<NotificationsCubit>().markAsRead(item.id);
                }
              },
              borderRadius: BorderRadius.circular(ResponsiveHelper.radius(20)),
              child: Padding(
                padding: ResponsiveHelper.padding(all: 16),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: _getIconColor(item.title).withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(
                          ResponsiveHelper.radius(14),
                        ),
                      ),
                      child: Icon(
                        _getIcon(item.title),
                        color: _getIconColor(item.title),
                        size: ResponsiveHelper.radius(24),
                      ),
                    ),
                    SizedBox(width: ResponsiveHelper.width(16)),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Text(
                                  item.title,
                                  style: TextStyle(
                                    fontWeight: item.isRead
                                        ? FontWeight.w600
                                        : FontWeight.w800,
                                    fontSize: ResponsiveHelper.fontSize(15),
                                    color: Theme.of(
                                      context,
                                    ).textTheme.titleMedium?.color,
                                  ),
                                ),
                              ),
                              if (!item.isRead)
                                Container(
                                  width: 8,
                                  height: 8,
                                  decoration: BoxDecoration(
                                    color: Theme.of(context).primaryColor,
                                    shape: BoxShape.circle,
                                    boxShadow: [
                                      BoxShadow(
                                        color: Theme.of(
                                          context,
                                        ).primaryColor.withValues(alpha: 0.4),
                                        blurRadius: 4,
                                        spreadRadius: 1,
                                      ),
                                    ],
                                  ),
                                ),
                            ],
                          ),
                          SizedBox(height: ResponsiveHelper.height(6)),
                          Text(
                            item.body,
                            style: TextStyle(
                              fontSize: ResponsiveHelper.fontSize(13),
                              color: Theme.of(context)
                                  .textTheme
                                  .bodyMedium
                                  ?.color
                                  ?.withValues(alpha: 0.7),
                              height: 1.4,
                            ),
                          ),
                          SizedBox(height: ResponsiveHelper.height(10)),
                          Text(
                            DateFormat.jm().format(item.timestamp),
                            style: TextStyle(
                              fontSize: ResponsiveHelper.fontSize(11),
                              color: Colors.grey[400],
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  IconData _getIcon(String title) {
    title = title.toLowerCase();
    if (title.contains('order')) {
      return Icons.local_shipping_outlined;
    }
    if (title.contains('offer') ||
        title.contains('promo') ||
        title.contains('discount')) {
      return Icons.confirmation_number_outlined;
    }
    if (title.contains('wallet') || title.contains('payment')) {
      return Icons.account_balance_wallet_outlined;
    }
    if (title.contains('account') || title.contains('security')) {
      return Icons.shield_outlined;
    }
    return Icons.notifications_none_rounded;
  }

  Color _getIconColor(String title) {
    title = title.toLowerCase();
    if (title.contains('order')) {
      return Colors.blue;
    }
    if (title.contains('offer') ||
        title.contains('promo') ||
        title.contains('discount')) {
      return Colors.orange;
    }
    if (title.contains('wallet') || title.contains('payment')) {
      return Colors.green;
    }
    if (title.contains('account') || title.contains('security')) {
      return Colors.purple;
    }
    return Colors.teal;
  }
}
