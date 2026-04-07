import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_ecommerce_app/core/utils/responsive_helper.dart';
import 'package:flutter_ecommerce_app/features/home/presentation/cubit/home_cubit.dart';

class BottomNavItem extends StatelessWidget {
  final int index;
  final bool isSelected;
  final dynamic item;

  const BottomNavItem({
    super.key,
    required this.index,
    required this.isSelected,
    required this.item,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => context.read<HomeCubit>().changePage(index),
      child: SizedBox(
        width: ResponsiveHelper.width(60),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              item.icon,
              size: ResponsiveHelper.radius(24),
              color: isSelected
                  ? Theme.of(context).colorScheme.primary
                  : Theme.of(
                      context,
                    ).bottomNavigationBarTheme.unselectedItemColor,
            ),
            if (isSelected)
              Container(
                margin: EdgeInsets.only(top: ResponsiveHelper.height(4)),
                width: ResponsiveHelper.radius(5),
                height: ResponsiveHelper.radius(5),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.primary,
                  shape: BoxShape.circle,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
