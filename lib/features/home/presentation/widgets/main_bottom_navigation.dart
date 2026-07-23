import 'package:flutter/material.dart';
import 'package:flutter_ecommerce_app/core/theme/app_colors_extension.dart';
import 'package:flutter_ecommerce_app/core/utils/responsive_helper.dart';
import 'package:flutter_ecommerce_app/features/home/data/static_menu.dart';
import 'package:flutter_ecommerce_app/features/home/presentation/widgets/bottom_nav_item.dart';

class MainBottomNavigation extends StatelessWidget {
  final int currentIndex;

  const MainBottomNavigation({super.key, required this.currentIndex});

  @override
  Widget build(BuildContext context) {
    final colorsExtension = Theme.of(context).extension<AppColorsExtension>();
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(ResponsiveHelper.radius(30)),
        ),
        boxShadow: [
          BoxShadow(
            color: (colorsExtension?.shadow ?? Colors.black)
                .withValues(alpha: 0.1),
            blurRadius: ResponsiveHelper.radius(10),
            offset: Offset(0, -ResponsiveHelper.height(5)),
          ),
        ],
      ),
      child: BottomAppBar(
        shape: AutomaticNotchedShape(
          RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(
              top: Radius.circular(ResponsiveHelper.radius(30)),
            ),
          ),
          const CircleBorder(),
        ),
        notchMargin: ResponsiveHelper.width(8),
        color:
            Theme.of(context).bottomAppBarTheme.color ??
            Theme.of(context).cardColor,
        elevation: 0,
        padding: EdgeInsets.zero,
        child: SizedBox(
          height: ResponsiveHelper.height(60),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              BottomNavItem(
                index: 0,
                isSelected: currentIndex == 0,
                item: bottomTabItems[0],
              ),
              BottomNavItem(
                index: 1,
                isSelected: currentIndex == 1,
                item: bottomTabItems[1],
              ),
              SizedBox(width: ResponsiveHelper.width(56)),
              BottomNavItem(
                index: 2,
                isSelected: currentIndex == 2,
                item: bottomTabItems[2],
              ),
              BottomNavItem(
                index: 3,
                isSelected: currentIndex == 3,
                item: bottomTabItems[3],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
