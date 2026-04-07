import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import '../../../../core/utils/responsive_helper.dart';

class AddressCardActions extends StatelessWidget {
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;

  const AddressCardActions({
    super.key,
    this.onEdit,
    this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    if (onEdit == null && onDelete == null) return const SizedBox.shrink();

    return PopupMenuButton<String>(
      icon: Icon(
        Icons.more_vert,
        color: Theme.of(context).disabledColor,
        size: ResponsiveHelper.height(20),
      ),
      padding: EdgeInsets.zero,
      constraints: const BoxConstraints(),
      onSelected: (value) {
        if (value == 'edit' && onEdit != null) {
          onEdit!();
        } else if (value == 'delete' && onDelete != null) {
          onDelete!();
        }
      },
      itemBuilder: (context) => [
        if (onEdit != null)
          PopupMenuItem(
            value: 'edit',
            child: Row(
              children: [
                Icon(
                  Icons.edit_outlined,
                  size: ResponsiveHelper.height(18),
                  color: Theme.of(context).textTheme.bodyMedium?.color,
                ),
                SizedBox(width: ResponsiveHelper.width(8)),
                Text(
                  'address.edit'.tr(),
                  style: TextStyle(
                    fontSize: ResponsiveHelper.fontSize(14),
                  ),
                ),
              ],
            ),
          ),
        if (onDelete != null)
          PopupMenuItem(
            value: 'delete',
            child: Row(
              children: [
                Icon(
                  Icons.delete_outline,
                  size: ResponsiveHelper.height(18),
                  color: Theme.of(context).colorScheme.error,
                ),
                SizedBox(width: ResponsiveHelper.width(8)),
                Text(
                  'address.delete'.tr(),
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.error,
                    fontSize: ResponsiveHelper.fontSize(14),
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}
