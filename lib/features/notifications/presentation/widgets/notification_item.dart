import 'package:flutter/material.dart';
import 'package:flutter_ecommerce_app/core/theme/app_colors_extension.dart';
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
    final theme = Theme.of(context);
    final colorsExtension = theme.extension<AppColorsExtension>();
    return Dismissible(
      key: Key(item.id),
      direction: DismissDirection.endToStart,
      onDismissed: (_) {
        context.read<NotificationsCubit>().deleteNotification(item.id);
      },
      background: Container(
        margin: EdgeInsets.only(bottom: ResponsiveHelper.height(12)),
        decoration: BoxDecoration(
          color: theme.colorScheme.error,
          borderRadius: BorderRadius.circular(ResponsiveHelper.radius(20)),
        ),
        alignment: AlignmentDirectional.centerEnd,
        padding: EdgeInsetsDirectional.only(end: ResponsiveHelper.width(20)),
        child: Icon(Icons.delete_outline, color: theme.colorScheme.onPrimary),
      ),
      child: FadeInUp(
        child: Container(
          margin: EdgeInsets.only(bottom: ResponsiveHelper.height(12)),
          decoration: BoxDecoration(
            color: theme.cardColor,
            borderRadius: BorderRadius.circular(ResponsiveHelper.radius(20)),
            boxShadow: [
              BoxShadow(
                color: (colorsExtension?.shadow ?? Colors.black).withValues(alpha: 0.03),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
            border: !item.isRead
                ? Border.all(
                    color: theme.primaryColor.withValues(alpha: 0.2),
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
                        color: _getIconColor(context, item.title).withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(
                          ResponsiveHelper.radius(14),
                        ),
                      ),
                      child: Icon(
                        _getIcon(item.title),
                        color: _getIconColor(context, item.title),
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
                                    color: theme.textTheme.titleMedium?.color,
                                  ),
                                ),
                              ),
                              if (!item.isRead)
                                Container(
                                  width: 8,
                                  height: 8,
                                  decoration: BoxDecoration(
                                    color: theme.primaryColor,
                                    shape: BoxShape.circle,
                                    boxShadow: [
                                      BoxShadow(
                                        color: theme.primaryColor.withValues(alpha: 0.4),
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
                              color: theme.textTheme.bodyMedium?.color?.withValues(alpha: 0.7),
                              height: 1.4,
                            ),
                          ),
                          SizedBox(height: ResponsiveHelper.height(10)),
                          Text(
                            DateFormat.jm().format(item.timestamp),
                            style: TextStyle(
                              fontSize: ResponsiveHelper.fontSize(11),
                              color: theme.hintColor,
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

  Color _getIconColor(BuildContext context, String title) {
    final theme = Theme.of(context);
    final colorsExtension = theme.extension<AppColorsExtension>();
    title = title.toLowerCase();
    if (title.contains('order')) {
      return theme.primaryColor;
    }
    if (title.contains('offer') ||
        title.contains('promo') ||
        title.contains('discount')) {
      return colorsExtension?.warning ?? Colors.orange;
    }
    if (title.contains('wallet') || title.contains('payment')) {
      return colorsExtension?.success ?? Colors.green;
    }
    if (title.contains('account') || title.contains('security')) {
      return Colors.purple;
    }
    return Colors.teal;
  }
}
