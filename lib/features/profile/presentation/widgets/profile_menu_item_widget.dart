import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_ecommerce_app/core/theme/app_colors_extension.dart';
import 'package:flutter_ecommerce_app/core/utils/responsive_helper.dart';
import '../../../../core/bloc/app_bloc.dart';
import '../../../../core/bloc/app_event.dart';
import '../models/profile_menu_item.dart';

class ProfileMenuItemWidget extends StatelessWidget {
  final ProfileMenuItem item;
  const ProfileMenuItemWidget({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorsExtension = theme.extension<AppColorsExtension>();
    final isDark = theme.brightness == Brightness.dark;

    return Container(
      margin: EdgeInsets.symmetric(
        horizontal: ResponsiveHelper.width(16),
        vertical: ResponsiveHelper.height(6),
      ),
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(ResponsiveHelper.radius(16)),
        boxShadow: [
          BoxShadow(
            color: (colorsExtension?.shadow ?? Colors.black)
                .withValues(alpha: isDark ? 0.2 : 0.04),
            blurRadius: ResponsiveHelper.radius(15),
            offset: Offset(0, ResponsiveHelper.height(4)),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {
            HapticFeedback.lightImpact();
            _handleTap(context);
          },
          borderRadius: BorderRadius.circular(ResponsiveHelper.radius(16)),
          child: Padding(
            padding: ResponsiveHelper.padding(horizontal: 16, vertical: 12),
            child: Row(
              children: [
                Container(
                  padding: ResponsiveHelper.padding(all: 10),
                  decoration: BoxDecoration(
                    color: item.isDestructive
                        ? theme.colorScheme.error.withValues(alpha: 0.1)
                        : theme.primaryColor.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(
                      ResponsiveHelper.radius(12),
                    ),
                  ),
                  child: Icon(
                    item.icon,
                    color: item.isDestructive ? theme.colorScheme.error : theme.primaryColor,
                    size: ResponsiveHelper.radius(22),
                  ),
                ),
              SizedBox(width: ResponsiveHelper.width(16)),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      item.title.tr(),
                      style: theme.textTheme.bodyLarge?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: item.isDestructive ? theme.colorScheme.error : null,
                      ),
                    ),
                      if (item.subtitle != null) ...[
                        SizedBox(height: ResponsiveHelper.height(2)),
                        Text(
                          item.subtitle!.tr(),
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.hintColor,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                if (item.trailingBuilder != null)
                  item.trailingBuilder!(context)
                else
                  Icon(
                    Icons.arrow_forward_ios_rounded,
                    size: ResponsiveHelper.radius(14),
                    color: theme.hintColor.withValues(alpha: 0.5),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _handleTap(BuildContext context) {
    switch (item.type) {
      case ProfileMenuActionType.navigation:
        if (item.route != null) {
          Navigator.pushNamed(context, item.route!);
        }
        break;
      case ProfileMenuActionType.logout:
        context.read<AppBloc>().add(LoggedOut());
        break;
    }
  }
}
