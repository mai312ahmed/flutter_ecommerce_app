import 'package:easy_localization/easy_localization.dart' hide TextDirection;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../../core/utils/responsive_helper.dart';

class CategorySidebarItem extends StatelessWidget {
  final Map<String, dynamic> category;
  final bool isSelected;
  final VoidCallback onTap;

  const CategorySidebarItem({
    super.key,
    required this.category,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        HapticFeedback.lightImpact();
        onTap();
      },
      child: Container(
        padding: ResponsiveHelper.padding(
          vertical: 10,
          min: 5,
          max: 10,
          horizontal: 4,
        ),
        decoration: BoxDecoration(
          color: isSelected ? Theme.of(context).cardColor : Colors.transparent,
          border: isSelected
              ? Border(
                  left: Directionality.of(context) == TextDirection.ltr
                      ? BorderSide(
                          color: Theme.of(context).primaryColor,
                          width: ResponsiveHelper.width(4, min: 3),
                        )
                      : BorderSide.none,
                  right: Directionality.of(context) == TextDirection.rtl
                      ? BorderSide(
                          color: Theme.of(context).primaryColor,
                          width: ResponsiveHelper.width(4, min: 3),
                        )
                      : BorderSide.none,
                )
              : null,
        ),
        child: Column(
          children: [
            Icon(
              category['icon'] as IconData,
              color: isSelected
                  ? Theme.of(context).primaryColor
                  : Theme.of(context).hintColor,
              size: ResponsiveHelper.radius(26, min: 22, max: 30),
            ),
            SizedBox(height: ResponsiveHelper.height(6)),
            Text(
              (category['name'] as String).tr(),
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: ResponsiveHelper.fontSize(11, min: 10, max: 13),
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                color: isSelected
                    ? Theme.of(context).primaryColor
                    : Theme.of(context).textTheme.bodySmall?.color,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}
